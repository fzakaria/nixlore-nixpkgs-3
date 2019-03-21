From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Thu, 21 Mar 2019 17:00:34 +0000
Message-ID: <56411.rc267861190@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc260276992@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc260276992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r267861190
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

I'm still not convinced this is a good idea. I think having two different ways of adding packages in the container will make things difficult to debug, not easier, and doing this means that you're forced to have a `buildEnv` even if you only need a single package.

I think the reason I'm so uncomfortable with this is that it feels like a way to globally install packages, which we shouldn't ever need to do in an immutable environment entirely built with Nix.
