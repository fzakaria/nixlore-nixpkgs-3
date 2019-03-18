From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Mon, 18 Mar 2019 18:15:45 +0000
Message-ID: <55179.rc266577321@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc264939265@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc264939265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r266577321
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -0,0 +1,217 @@
> [...]
> +        ++ map escapeShellArg container.extraDockerOptions
> +        ++ [container.image]
> +        ++ map escapeShellArg container.cmd
> +      );
> +      ExecStartPre = "-${pkgs.docker}/bin/docker rm -f %n";
> +      ExecStop = "${pkgs.docker}/bin/docker stop %n";
> +      ExecStopPost = "-${pkgs.docker}/bin/docker rm -f %n";
> +      ExecReload = "${pkgs.docker}/bin/docker restart %n";

OK cool, I'm leaving ExecReload undefined for now, with a comment explaining why.
