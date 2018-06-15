From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Fri, 15 Jun 2018 13:30:17 +0000
Message-ID: <42060.rc195732587@nixpkgs.nixlore.dev>
In-Reply-To: <42060.patch.2827a4f75aee@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.patch.2827a4f75aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r195732587
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -320,6 +320,23 @@ mapAliases (rec {
> [...]
> +  # cross aliases
> +
> +  arm-frc-linux-gnueabi-eglibc = pkgsCross.arm-frc-linux-gnueabi.eglibc;
> +  arm-frc-linux-gnueabi-linux-api-headers = pkgsCross.arm-frc-linux-gnueabi.buildPackages.linuxHeaders;
> +  arm-frc-linux-gnueabi-binutils = pkgsCross.arm-frc-linux-gnueabi.buildPackages.binutils;
> +  arm-frc-linux-gnueabi-gcc = pkgsCross.arm-frc-linux-gnueabi.buildPackages.gcc;
> +
> +  gcc-arm-embedded-4_8 = pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc48;

These don't look at all the same. `gcc-arm-embedded` has things like soft-float libraries, some embedded libc, etc.
