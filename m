From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: provide python3Packages.yoda
Date: Mon, 13 Jan 2020 20:55:31 +0000
Message-ID: <77642.rc366023123@nixpkgs.nixlore.dev>
In-Reply-To: <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
References: <77642@nixpkgs.nixlore.dev> <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77642#discussion_r366023123
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, python2Packages, root, makeWrapper, zlib, withRootSupport ? false }:
> +{ stdenv, fetchurl, pythonPackages, root, makeWrapper, zlib, withRootSupport ? false }:

Please do not use `pythonPackages` anymore, unless a versioned set is used by the caller (so also in `all-packages.nix`).
