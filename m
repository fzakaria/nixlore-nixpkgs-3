From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docker-containers: Consider the exit status of docker run in ExecStop
Date: Wed, 25 Dec 2019 22:35:28 +0000
Message-ID: <76444.c568935685@nixpkgs.nixlore.dev>
In-Reply-To: <76444@nixpkgs.nixlore.dev>
References: <76444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76444#issuecomment-568935685
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build nixos/tests/nginx.nix` (or `nix-build nixos/tests/docker.nix`)

That's exactly what I was looking for, thank you! I'm still learning how to properly interface with the Nix language, so basic things like these are still not obvious to me.

> It is unset currently for declarative docker containers, which means it has type `simple`. It also seems like you want behavior of type `oneshot`.

The `oneshot` type is not is not what I'm looking for (I may have used the wrong terminology in my issue). I do want the service to stop when the main process exits, I just want the service to stop successfully if the main process succeeded and currently it doesn't.

> You may set it with:
> 
> ```
> systemd.services.docker-mycontainer.serviceConfig.Type = "oneshot";
> ```

\*`mkForce` and you'd also have to `mkForce` `serviceConfig.Restart` because oneshot doesn't work with `Restart=always` iirc.

You could to it that way but having to fiddle with systemd services to get your docker containers to behave the way you want is a bit unclean IMO and actually not at all obvious to someone who doesn't know how `docker-containers` are implemented in NixOS.  
They'd also have to know about `mkForce` and that it's the solution to Nix complaining about unique values being declared in multiple places (which I didn't back then).

> Also, you may use `preStop` option (https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.prestop) instead of ExecStop, which already is bash script.

That sounds cleaner, I'll take a look. Thanks!
