From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Mon, 28 Aug 2017 11:55:02 +0000
Message-ID: <28635.rc135505492@nixpkgs.nixlore.dev>
In-Reply-To: <28635.patch.8a2a3dad8007@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev> <28635.patch.8a2a3dad8007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#discussion_r135505492
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +
> +  configurePhase = ''
> +    mkdir build && cd build
> +    cmake \
> +    -DCMAKE_INSTALL_PREFIX=$out \
> +    -DINCLUDE_INSTALL_DIR=$out/include/dlang/ldc \
> +    ..

This should not be necessary. Try to add `cmake` to `buildInputs` and set `cmakeFlagsArray=("-DINCLUDE_INSTALL_DIR=$out/include/dlang/ldc")` in `preConfigure` instead.
