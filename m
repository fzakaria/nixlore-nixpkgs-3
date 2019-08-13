From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: override libunwind
Date: Tue, 13 Aug 2019 16:46:48 +0000
Message-ID: <65537.rc313501864@nixpkgs.nixlore.dev>
In-Reply-To: <65537.rc311658837@nixpkgs.nixlore.dev>
References: <65537@nixpkgs.nixlore.dev> <65537.rc311658837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65537#discussion_r313501864
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/libunwind.nix b/pkgs/development/compilers/llvm/8/libunwind.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, version, fetch, cmake, fetchpatch }:
> +{ stdenv, version, fetch, cmake, fetchpatch, enableShared ? true }:

Perhaps it's not so important. Some users might want to fine tune which packages are static and which are shared (in some cases like kerberos, no static version is available). It's nice to have a specific flag for this, although you can always just override the stdenv being used.
