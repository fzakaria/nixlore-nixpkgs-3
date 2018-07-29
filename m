From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Sun, 29 Jul 2018 06:37:11 +0000
Message-ID: <44186.rc205962488@nixpkgs.nixlore.dev>
In-Reply-To: <44186.patch.08655b16f29e@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev> <44186.patch.08655b16f29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#discussion_r205962488
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -111,10 +131,14 @@ stdenv.mkDerivation (rec {
> [...]
> +    export MOZCONFIG=$(pwd)/mozconfig
> +
> +    # Set C flags for Rust's bindgen program. Unlike ordinary C
> +    # compilation, bindgen does not invoke $CC directly. Instead it
> +    # uses LLVM's libclang. To make sure all necessary flags are
> +    # included we need to look in a few places.
> +    # TODO: generalize this process for other use-cases.
> +    echo "ac_add_options BINDGEN_CFLAGS='$(< ${stdenv.cc}/nix-support/libc-cflags) $(< ${stdenv.cc}/nix-support/cc-cflags) ${stdenv.cc.default_cxx_stdlib_compile} -idirafter ${llvmPackages.clang.cc}/lib/clang/${lib.getVersion llvmPackages.clang}/include $NIX_CFLAGS_COMPILE'" >> $MOZCONFIG

this looks a bit brittle
