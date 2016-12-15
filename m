From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHC pax fixes
Date: Thu, 15 Dec 2016 12:32:08 +0000
Message-ID: <21163.rc92600260@nixpkgs.nixlore.dev>
In-Reply-To: <21163.rc92585437@nixpkgs.nixlore.dev>
References: <21163@nixpkgs.nixlore.dev> <21163.rc92585437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21163#discussion_r92600260
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.0.1.nix b/pkgs/development/compilers/ghc/8.0.1.nix
> @@ -57,6 +74,15 @@ stdenv.mkDerivation rec {
>    stripDebugFlags = [ "-S" ] ++ stdenv.lib.optional (!stdenv.isDarwin) "--keep-file-symbols";
>  
>    postInstall = ''
> +    # ghci uses mmap with rwx protection at it implements dynamic

Indeed, I copied it verbatim from the existing PaX bits applied to 7.6.3... 
Which in turn seem to be based on Gentoo's ebuilds.... which looks to originate with [this commit](https://github.com/gentoo-haskell/gentoo-haskell/commit/13d65c27e1723ad9d2dacd1c4cf6d0b184aebf40) (from 2010).

I'll fix the typo in our tree instead of propagating it 👍
