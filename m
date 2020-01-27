From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Mon, 27 Jan 2020 16:56:43 +0000
Message-ID: <78366.rc371361194@nixpkgs.nixlore.dev>
In-Reply-To: <78366.rc371124557@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.rc371124557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r371361194
X-GitHub-Login: mkaito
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

I think I ran into some weird state issues with failed container units, but I can't remember. I wrote this 7 months ago. I've removed it for now.
