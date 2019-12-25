From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docker-containers: Consider the exit status of docker run in ExecStop
Date: Wed, 25 Dec 2019 23:15:44 +0000
Message-ID: <76444.c568937286@nixpkgs.nixlore.dev>
In-Reply-To: <76444@nixpkgs.nixlore.dev>
References: <76444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76444#issuecomment-568937286
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, you may use `preStop` option (https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.prestop) instead of ExecStop, which already is bash script.
> 
> That sounds cleaner, I'll take a look. Thanks!

I tried it out and it does indeed look a bit cleaner but I have a few issues with it:

* It's not that much cleaner
* It's not immediately obvious that it fills out the `ExecStop` field anymore, you have to know or look up what the option does
* It now has to be written outside the `serviceConfig` which rips it out of the context of the other `Exec*` options and makes it even less clear
* It puts a script in the form of a nix store path as an argument to `ExecStop=` in the unit file which adds a layer of abstraction for users looking at `docker-containers`' services through `systemctl`
