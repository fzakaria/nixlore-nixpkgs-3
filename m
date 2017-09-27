From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Wed, 27 Sep 2017 20:18:10 +0000
Message-ID: <29541.rc141456170@nixpkgs.nixlore.dev>
In-Reply-To: <29541.patch.fb7ebf3c93f3@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev> <29541.patch.fb7ebf3c93f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#discussion_r141456170
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/clang/default.nix b/pkgs/development/compilers/llvm/5/clang/default.nix
> @@ -0,0 +1,97 @@
> +{ stdenv, fetch, cmake, libxml2, libedit, llvm, version, release_version, clang-tools-extra_src, python
> +, fixDarwinDylibNames
> +, enableManpages ? false
> +}:
> +
> +let
> +  gcc = if stdenv.cc.isGNU then stdenv.cc.cc else stdenv.cc.cc.gcc;

Just noticed this, `cc.cc.gcc` doesn't exist on other cc wrappers. Since it's only referenced on linux I think it's better to just inline it.
