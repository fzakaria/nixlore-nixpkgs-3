From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sat, 15 Dec 2018 18:47:29 +0000
Message-ID: <52255.rc241957457@nixpkgs.nixlore.dev>
In-Reply-To: <52255.patch.1a6d8496353a@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev> <52255.patch.1a6d8496353a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#discussion_r241957457
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
> @@ -17,6 +18,9 @@
>    # library instead of the faster but GPLed integer-gmp library.
>    enableIntegerSimple ? !(stdenv.lib.any (stdenv.lib.meta.platformMatch stdenv.hostPlatform) gmp.meta.platforms), gmp
>  
> +, # Allows this GHC to produce binaries that have DWARF debug symbols.
> +  enableDwarf ? (!stdenv.isDarwin) # elfutils libdw supports only ELF

Is there a better expression than `!stdenv.isDarwin` I could use that gives me "all ELF platforms"?
