From: "blogle" <blogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Wed, 27 Nov 2019 19:25:54 +0000
Message-ID: <74283.rc351462498@nixpkgs.nixlore.dev>
In-Reply-To: <74283.rc351325619@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.rc351325619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r351462498
X-GitHub-Login: blogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,78 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.rdma-core ];
> +    services.udev.packages =
> +      let patchedUdevRules = pkgs.stdenv.mkDerivation {

strangely this change causes my deploy script to hang, so I reverted to the mkDerivation call
