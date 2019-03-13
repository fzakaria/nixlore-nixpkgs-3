From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] NixOS: Run Docker containers as declarative systemd services
Date: Wed, 13 Mar 2019 01:02:26 +0000
Message-ID: <55179.rc264941783@nixpkgs.nixlore.dev>
In-Reply-To: <55179.rc264939265@nixpkgs.nixlore.dev>
References: <55179@nixpkgs.nixlore.dev> <55179.rc264939265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55179#discussion_r264941783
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

Aha, that's a good idea - it means systemctl will report that it can't perform a non-restarting reload on these services, right?
