From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Sat, 25 May 2019 10:04:18 +0000
Message-ID: <62042.rc287557922@nixpkgs.nixlore.dev>
In-Reply-To: <62042.patch.84742e22934d@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.patch.84742e22934d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r287557922
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -61,6 +63,9 @@ in {
>            ${optionalString config.ec2.hvm ''
>              ec2.hvm = true;
>            ''}
> +          ${optionalString config.ec2.efi ''
> +            ec2.efi = true;

Implemented in the same pattern as `ec2.hvm`, but I don't know the reason for this.
