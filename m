From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Thu, 28 Nov 2019 14:04:54 +0000
Message-ID: <54925.rc351796331@nixpkgs.nixlore.dev>
In-Reply-To: <54925.patch.510c66aa4d74@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev> <54925.patch.510c66aa4d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#discussion_r351796331
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
> @@ -0,0 +1,110 @@
> [...]
> +        type = types.package;
> +      };
> +      runcPackage = mkOption {
> +        default = pkgs.runc;
> +        description = "runc package to be used";
> +        type = types.package;
> +      };
> +      conmonPackage = mkOption {

Same, in fact same for all packages. It's better to wrap them.
