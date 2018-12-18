From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Tue, 18 Dec 2018 12:46:25 +0000
Message-ID: <50866.rc242522605@nixpkgs.nixlore.dev>
In-Reply-To: <50866.patch.bceda586eb83@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.patch.bceda586eb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r242522605
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -59,28 +52,69 @@ stdenv.mkDerivation {
> [...]
> +
> +    "${setBuild}.cxx=${buildPackages.stdenv.cc}/bin/c++"
> +    "${setHost}.cxx=${buildPackages.stdenv.cc}/bin/c++"
> +    "${setTarget}.cxx=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++"
> +
> +    "${setBuild}.jemalloc=${hostJemalloc}/lib/libjemalloc_pic.a"
> +    "${setHost}.jemalloc=${hostJemalloc}/lib/libjemalloc_pic.a"
> +    "${setTarget}.jemalloc=${targetJemalloc}/lib/libjemalloc_pic.a"

@Ericson2314 this one seems actually undefined, when I try to build `nix-build default.nix -A pkgsCross.aarch64-multiplatform.rustc`
