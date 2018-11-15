From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudstack-image: initial import
Date: Thu, 15 Nov 2018 15:42:58 +0000
Message-ID: <44573.rc233894864@nixpkgs.nixlore.dev>
In-Reply-To: <44573.rc208060410@nixpkgs.nixlore.dev>
References: <44573@nixpkgs.nixlore.dev> <44573.rc208060410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44573#discussion_r233894864
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix b/nixos/maintainers/scripts/cloudstack/cloudstack-image.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +{
> +  imports =
> +    [ ../../../modules/virtualisation/cloudstack-config.nix ];
> +
> +  system.build.cloudstackImage = import ../../../lib/make-disk-image.nix {
> +    inherit lib config;
> +    pkgs = import ../../../.. { inherit (pkgs) system; }; # ensure we use the regular qemu-kvm package

Can you test if using `pkgs` just work?
