From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Sat, 23 Jun 2018 18:08:05 +0000
Message-ID: <42060.rc197619037@nixpkgs.nixlore.dev>
In-Reply-To: <42060.rc195732867@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.rc195732867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r197619037
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -320,6 +320,23 @@ mapAliases (rec {
> [...]
> +  gcc-arm-embedded-4_9 = pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc49;
> +  gcc-arm-embedded-5 = pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc5;
> +  gcc-arm-embedded-6 = pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc6;
> +  gcc-arm-embedded = pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc;
> +
> +  avrgcclibc = throw "avrgcclibs are now separate packages, install avrbinutils, avrgcc and avrlibc";
> +  avrbinutils = pkgsCross.avr-atmel.buildPackages.binutils;
> +  avrgcc = pkgsCross.avr-atmel.buildPackages.gcc;

Actually, maybe we can disable hardening for certain target platforms?
