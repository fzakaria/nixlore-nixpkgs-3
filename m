From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: override libunwind
Date: Wed, 07 Aug 2019 20:28:41 +0000
Message-ID: <65537.rc311748783@nixpkgs.nixlore.dev>
In-Reply-To: <65537.rc311658837@nixpkgs.nixlore.dev>
References: <65537@nixpkgs.nixlore.dev> <65537.rc311658837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65537#discussion_r311748783
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/libunwind.nix b/pkgs/development/compilers/llvm/8/libunwind.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, version, fetch, cmake, fetchpatch }:
> +{ stdenv, version, fetch, cmake, fetchpatch, enableShared ? true }:

Do we? What is the use case for specifying this at individual package granularity?
