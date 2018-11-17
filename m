From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudstack-image: initial import
Date: Sat, 17 Nov 2018 19:43:34 +0000
Message-ID: <44573.rc234418969@nixpkgs.nixlore.dev>
In-Reply-To: <44573.rc208060410@nixpkgs.nixlore.dev>
References: <44573@nixpkgs.nixlore.dev> <44573.rc208060410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44573#discussion_r234418969
X-GitHub-Login: vincentbernat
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

It works just with `pkgs`. I'll update the PR.
