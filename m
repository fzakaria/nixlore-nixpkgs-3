From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Sun, 17 May 2020 20:48:01 +0000
Message-ID: <74283.rc426303286@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r426303286
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,92 @@
> [...]
> +    systemd.units = let
> +      mkUnit = name: lib.nameValuePair name ({
> +        unit = pkgs.runCommand "unit" { preferLocalBuild = true; } ''
> +          mkdir -p $out
> +          ln -s ${pkgs.rdma-core}/lib/systemd/system/${name} $out/${name}
> +        '';
> +      });
> +    in lib.listToAttrs (map mkUnit [

Am I right to assume this is basically all packages from `rdma-core` except `rdma-load-modules@`?
Can't you patch `rdma-load-modules@` in `pkgs/os-specific/linux/rdma-core/default.nix `, add it here as well, and drop the duplication from above?
