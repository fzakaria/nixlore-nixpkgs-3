From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: override libunwind
Date: Wed, 07 Aug 2019 16:54:19 +0000
Message-ID: <65537.rc311658837@nixpkgs.nixlore.dev>
In-Reply-To: <65537.patch.cdee3b7966e5@nixpkgs.nixlore.dev>
References: <65537@nixpkgs.nixlore.dev> <65537.patch.cdee3b7966e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65537#discussion_r311658837
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/libunwind.nix b/pkgs/development/compilers/llvm/8/libunwind.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, version, fetch, cmake, fetchpatch }:
> +{ stdenv, version, fetch, cmake, fetchpatch, enableShared ? true }:

The modified `stdenv` for `pkgsStatic` was recently extended to carry a `static` flag, this can be used for the default argument, making the explicit override in the static overlay unnecessary.
```suggestion
{ stdenv, version, fetch, cmake, fetchpatch, enableShared ? !(lib.hasAttr "static" stdenv) }:
```
You could even take it one step further and remove `enableShared` and check the implicit parameter in the cmakeFlags directly.
