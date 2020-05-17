From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Sun, 17 May 2020 20:16:53 +0000
Message-ID: <74283.rc426300360@nixpkgs.nixlore.dev>
In-Reply-To: <74283.rc351325619@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.rc351325619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r426300360
X-GitHub-Login: flokli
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

Is there any reason not to patch these udev rules inside `pkgs/os-specific/linux/rdma-core/default.nix` itself?
Then you could just set services.udev.packages = [ pkgs.rdma-core ]; and be done.
