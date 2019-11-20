From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Wed, 20 Nov 2019 15:21:38 +0000
Message-ID: <73819.rc348543491@nixpkgs.nixlore.dev>
In-Reply-To: <73819.patch.b5b49edae3d3@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.patch.b5b49edae3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r348543491
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -1,11 +1,11 @@
>  { config, lib, stdenv, fetchurl, pkgs, buildPackages, callPackage
> -, enableThreading ? stdenv ? glibc, coreutils, makeWrapper
> +, enableThreading ? true, coreutils, makeWrapper

Wouldn't it make sense to change the default to `(stdenv.isDarwin or (stdenv ? glibc))`?
