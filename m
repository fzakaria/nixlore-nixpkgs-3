From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 04 May 2020 20:25:44 +0000
Message-ID: <53416.c623686700@nixpkgs.nixlore.dev>
In-Reply-To: <53416@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#issuecomment-623686700
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I looked at the mailman PR, and I'm not quite clear on what structure we want for the Django app.

Also, this project has a pretty complicated architecture:
>The project relies on the following components and services to work:
> - A web application server (Python/Django/Gunicorn)
> - A PostgreSQL database to store application data
> - A redis server to store cache and tasks data
> - A celery worker to run asynchronous tasks (such as music import)
> - A celery scheduler to run recurrent tasks
> - A ntp-synced clock to ensure federation is working seamlessly

It seems like we want package the API server separately from the frontend server, and then hook that together with all the other stuff in the NixOS module.
