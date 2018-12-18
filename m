From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Tue, 18 Dec 2018 15:22:58 +0000
Message-ID: <50866.rc242579865@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc242522605@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc242522605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r242579865
X-GitHub-Login: Ericson2314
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

Yeah that's OK. For now. I need to change something in booter.nix to avoid these issues. Need to throw in a `buildPackages` to get the cross compiler vs cross compiler compiler, which is the immediate need anyways.
