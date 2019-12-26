From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docker-containers: Consider the exit status of docker run in ExecStop
Date: Thu, 26 Dec 2019 07:58:04 +0000
Message-ID: <76444.c569004599@nixpkgs.nixlore.dev>
In-Reply-To: <76444@nixpkgs.nixlore.dev>
References: <76444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76444#issuecomment-569004599
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, this sounds reasonable.

What about removing ExecStop entirely? Looking at https://docs.docker.com/engine/reference/commandline/stop/:

> The main process inside the container will receive SIGTERM, and after a grace period, SIGKILL.

But this is almost systemd behavior when no ExecStop present (https://www.freedesktop.org/software/systemd/man/systemd.service.html):

> Since no ExecStop= was specified, systemd will send SIGTERM to all processes started from this service, and after a timeout also SIGKILL. 

The last bit (kill only main process instead of all subprocesses) can be achieved with KillMode=mixed (https://www.freedesktop.org/software/systemd/man/systemd.kill.html#KillMode=)
