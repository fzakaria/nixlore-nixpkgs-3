From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9103DebianBinary: init
Date: Fri, 25 Dec 2026 16:58:24 +0000
Message-ID: <607234.rc5056171093@nixpkgs.nixlore.dev>
In-Reply-To: <607234.rc5055521670@nixpkgs.nixlore.dev>
References: <607234@nixpkgs.nixlore.dev> <607234.rc5055521670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607234#discussion_r5056171093
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225165824.HAGj12zkFZW-1GwCYvzpnoflM_lk_SrGxxRHmGbvY6c@z>

> diff --git a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
> @@ -0,0 +1,357 @@
> [...]
> +      ];
> +    };
> +    powerpc64-linux = {
> +      toolPrefix = "powerpc64-linux-gnu-";
> +      src = {
> +        urls = [
> +          "https://deb.debian.org/debian/pool/main/g/ghc/ghc_9.10.3-4_ppc64el.deb"
> +          "https://snapshot.debian.org/archive/debian/20261225T123334Z/pool/main/g/ghc/ghc_9.10.3-4_ppc64el.deb"

This is [powerpc64le-linux](https://wiki.debian.org/ppc64el) (little-endian, POWER8 or later, AltiVec + VSX extensions), not [powerpc64-linux](https://wiki.debian.org/PPC64) (big-endian, supports much older CPUs, only *maybe* AltiVec). ppc64el (they also use "el" for LE MIPS, LE MicroBlaze, …) lives in Debian proper because it's what IBM still supports, ppc64 lives in Debian Ports instead: https://www.debian.org/ports/

Please stick to `ftp.ports.debian.org/debian-ports/pool-ppc64` for the live URL, and `snapshot.debian.org/archive/debian-ports/<timestamp>/pool-ppc64` for the longer-living one.

Adding a separate `ghc*DebianBinary` entry for powerpc64le-linux was being done in https://github.com/NixOS/nixpkgs/pull/489139 , seems like it was waiting for one of GHC maintainers to give it another look before it went stale?
