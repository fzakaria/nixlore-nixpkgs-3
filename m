From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Sun, 09 Feb 2020 06:55:33 +0000
Message-ID: <73819.rc376760057@nixpkgs.nixlore.dev>
In-Reply-To: <73819.rc348543491@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.rc348543491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r376760057
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -1,11 +1,11 @@
>  { config, lib, stdenv, fetchurl, pkgs, buildPackages, callPackage
> -, enableThreading ? stdenv ? glibc, coreutils, makeWrapper
> +, enableThreading ? true, coreutils, makeWrapper

I agree, the assert should be gone.
