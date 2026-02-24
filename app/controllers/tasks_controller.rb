class TasksController < ApplicationController
  def index
    @tasks = Task.where("user_id" => session["user_id"])
  end

  def create
    if session["user_id"] != nil
      @task = Task.new
      @task["description"] = params["description"]
      @task["user_id"] = session["user_id"]
      @task.save
      redirect_to "/tasks"
    else
      flash["notice"] = "Please Login/Signup as a User"
      redirect_to "/login"
    end
  end

  def destroy
    if session["user_id"] != nil
      @task = Task.find_by({ "id" => params["id"], "user_id" => session["user_id"] })
      @task.destroy
      redirect_to "/tasks"
    else
      flash["notice"] = "Please Login/Signup as a User"
      redirect_to "/login"
    end
  end
end
