From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Wed, 17 Apr 2019 04:36:02 +0000
Message-ID: <56555.rc276076162@nixpkgs.nixlore.dev>
In-Reply-To: <56555.patch.d591a109beee@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev> <56555.patch.d591a109beee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#discussion_r276076162
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/libc++/default.nix b/pkgs/development/compilers/llvm/8/libc++/default.nix
> @@ -22,16 +23,22 @@ stdenv.mkDerivation rec {
>    '' + lib.optionalString stdenv.hostPlatform.isMusl ''
>      patchShebangs utils/cat_files.py
>    '';
> -  nativeBuildInputs = [ cmake ] ++ stdenv.lib.optional stdenv.hostPlatform.isMusl python;
> +  nativeBuildInputs = [ cmake ]
> +    ++ stdenv.lib.optional (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isWasi) python;

@ericson2314 perhaps we should make this unconditional?
