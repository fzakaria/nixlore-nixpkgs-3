From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docker-containers: Consider the exit status of docker run in ExecStop
Date: Wed, 25 Dec 2019 18:54:05 +0000
Message-ID: <76444.c568922236@nixpkgs.nixlore.dev>
In-Reply-To: <76444@nixpkgs.nixlore.dev>
References: <76444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76444#issuecomment-568922236
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://www.freedesktop.org/software/systemd/man/systemd.service.html#Type=

It is unset currently for declarative docker containers, which means it has type `simple`. It also seems like you want behavior of type `oneshot`.

You may set it with:
```
systemd.services.docker-mycontainer.serviceConfig.Type = "oneshot";
```

Also, you may use `preStop` option (https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.prestop) instead of ExecStop, which already is bash script.
