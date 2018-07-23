From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross compiling for v4, v5, v6.
Date: Mon, 23 Jul 2018 15:27:50 +0000
Message-ID: <40604.rc204445555@nixpkgs.nixlore.dev>
In-Reply-To: <40604.patch.34941e987a59@nixpkgs.nixlore.dev>
References: <40604@nixpkgs.nixlore.dev> <40604.patch.34941e987a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40604#discussion_r204445555
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/default.nix b/pkgs/development/compilers/llvm/4/default.nix
> @@ -1,6 +1,6 @@
>  { lowPrio, newScope, stdenv, targetPlatform, cmake, libstdcxxHook
>  , libxml2, python2, isl, fetchurl, overrideCC, wrapCC, ccWrapperFun
> -, darwin
> +, darwin, hostLLVM

This should definitely be called buildLLVM.
