From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sat, 04 Aug 2018 09:40:53 +0000
Message-ID: <44446.rc207704479@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.cdb3e689f6b3@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.cdb3e689f6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207704479
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, pythonPackages, fetchurl, fetchFromGitHub }:
> +{ lib, pkgs, stdenv, python2Packages, fetchurl, fetchFromGitHub, fetchpatch }:

Don't pass in `pkgs`. Unused as well.
