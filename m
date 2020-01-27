From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Mon, 27 Jan 2020 09:08:10 +0000
Message-ID: <78366.rc371124557@nixpkgs.nixlore.dev>
In-Reply-To: <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.patch.0fa422068a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r371124557
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -185,9 +216,15 @@ let
> [...]
> -      ExecStop = ''${pkgs.bash}/bin/sh -c "[ $SERVICE_RESULT = success ] || ${pkgs.docker}/bin/docker stop %n"'';
> -      ExecStopPost = "-${pkgs.docker}/bin/docker rm -f %n";
> +
> +      ExecStartPre = ["-${pkgs.docker}/bin/docker rm -f ${name}"
> +                      "-${pkgs.docker}/bin/docker image prune -f"] ++
> +        (if (container.imageFile != null)
> +                then ["${pkgs.docker}/bin/docker load -i ${container.imageFile}"]
> +                else ["${pkgs.docker}/bin/docker pull ${container.image}"]);

Why do you want to explicitly pull the image? Since if the image is not locally found, Docker will try to pull it before the image is ran.
