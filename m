From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 26 Feb 2019 13:32:32 +0000
Message-ID: <56411.rc260284933@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc260276992@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc260276992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r260284933
X-GitHub-Login: alyssais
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

What sort of debugging purposes? AFAICT, there's nowhere you couldn't just use a buildEnv to throw in extra packages.
