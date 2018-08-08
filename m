From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Wed, 08 Aug 2018 22:04:10 +0000
Message-ID: <44767.rc208750974@nixpkgs.nixlore.dev>
In-Reply-To: <44767.rc208749889@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev> <44767.rc208749889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#discussion_r208750974
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
> @@ -134,16 +134,16 @@ stdenv.mkDerivation rec {
> [...]
>      # GHC is a bit confused on its cross terminology, as these would normally be
>      # the *host* tools.
> -    export CC="${targetCC}/bin/${targetCC.targetPrefix}cc"
> -    export CXX="${targetCC}/bin/${targetCC.targetPrefix}cxx"
> +    export CC="$CC_FOR_TARGET"
> +    export CXX="$CXX_FOR_TARGET"
>      # Use gold to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177
>      export LD="${targetCC.bintools}/bin/${targetCC.bintools.targetPrefix}ld${stdenv.lib.optionalString targetPlatform.isAarch32 ".gold"}"

Because we are forcing gold to be used
