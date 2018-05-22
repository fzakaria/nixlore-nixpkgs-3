From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Tue, 22 May 2018 22:00:28 +0000
Message-ID: <39743.rc190066947@nixpkgs.nixlore.dev>
In-Reply-To: <39743.patch.16da44b5c115@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev> <39743.patch.16da44b5c115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#discussion_r190066947
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/compiler-rt.nix b/pkgs/development/compilers/llvm/6/compiler-rt.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, version, fetch, cmake, python, llvm }:
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +  name = "compiler-rt-${version}";
> +  inherit version;
> +  src = fetch "compiler-rt" "16m7rvh3w6vq10iwkjrr1nn293djld3xm62l5zasisaprx117k6h";
> +
> +  nativeBuildInputs = [ cmake python llvm ];

Pretty sure LLVM is just a build tool here? So it is a `nativeBuildInput`.
