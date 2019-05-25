From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Sat, 25 May 2019 10:01:21 +0000
Message-ID: <62042.rc287557849@nixpkgs.nixlore.dev>
In-Reply-To: <62042.patch.84742e22934d@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.patch.84742e22934d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r287557849
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -51,7 +51,9 @@ in {
>      inherit lib config;
>      inherit (cfg) contents format name;
>      pkgs = import ../../../.. { inherit (pkgs) system; }; # ensure we use the regular qemu-kvm package
> -    partitionTableType = if config.ec2.hvm then "legacy" else "none";
> +    partitionTableType = if config.ec2.efi then "efi"
> +                         else if config.ec2.hvm then "legacy"

`ec2.hvm` is blocked by an assertion, but the implementation still seems to support it. I preserved the existing behavior.
