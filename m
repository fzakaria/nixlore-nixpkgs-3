From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Tue, 04 Jun 2019 16:27:27 +0000
Message-ID: <62042.rc290385310@nixpkgs.nixlore.dev>
In-Reply-To: <62042.patch.84742e22934d@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.patch.84742e22934d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r290385310
X-GitHub-Login: edolstra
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

Is `vpc` a sparse / compressed disk format? For Hydra it's important not to increase the size of the images a lot.
