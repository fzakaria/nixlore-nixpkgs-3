From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Wed, 27 Feb 2019 11:10:29 +0000
Message-ID: <56411.rc260700224@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc260276992@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc260276992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r260700224
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,84 @@
> [...]
> +            description = "Command to run inside the container";
> +          };
> +
> +          packages = mkOption {
> +            type = with types; loaOf (package);
> +            default = [];
> +            description = "A set of additional packages to provide";
> +          };

Yea, realistically the idea was to have that option be a prettier way of adding packages to a buildEnv. Also to separate "additional packages in the container" and "the command that's run".
