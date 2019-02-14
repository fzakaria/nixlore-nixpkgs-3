From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Thu, 14 Feb 2019 17:59:21 +0000
Message-ID: <55750.rc256944785@nixpkgs.nixlore.dev>
In-Reply-To: <55750.rc256896726@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev> <55750.rc256896726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#discussion_r256944785
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/clang/default.nix b/pkgs/development/compilers/llvm/5/clang/default.nix
> @@ -4,7 +4,6 @@
>  }:
>  
>  let
> -  gcc = if stdenv.cc.isGNU then stdenv.cc.cc else stdenv.cc.cc.gcc;

I think it depends per target. For WASM one probably doesn't need any GCC at all. For Linux, it probably needs some of them for compat with GCC-built binaries.
