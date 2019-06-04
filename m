From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Tue, 04 Jun 2019 16:41:18 +0000
Message-ID: <62042.rc290390832@nixpkgs.nixlore.dev>
In-Reply-To: <62042.rc290385310@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.rc290385310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r290390832
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -42,7 +42,7 @@ in {
>  
>      format = mkOption {
>        type = types.enum [ "raw" "qcow2" "vpc" ];
> -      default = "qcow2";
> +      default = "vpc";

I believe it's sparse but not compressed, comparisons:
```
└── [ 1193577472]  nixos-amazon-image-19.09pre130979.gfedcba-aarch64-linux.vhd
└── [ 1177550848]  nixos-amazon-image-19.09pre130979.gfedcba-aarch64-linux.qcow2
└── [ 1132745216]  nixos-amazon-image-19.09pre130979.gfedcba-x86_64-linux.vhd
└── [ 1116078080]  nixos-amazon-image-19.09pre130979.gfedcba-x86_64-linux.qcow2
```
