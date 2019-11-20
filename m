From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Wed, 20 Nov 2019 15:24:02 +0000
Message-ID: <73819.rc348545037@nixpkgs.nixlore.dev>
In-Reply-To: <73819.rc348543491@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.rc348543491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r348545037
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -1,11 +1,11 @@
>  { config, lib, stdenv, fetchurl, pkgs, buildPackages, callPackage
> -, enableThreading ? stdenv ? glibc, coreutils, makeWrapper
> +, enableThreading ? true, coreutils, makeWrapper

I followed the text in the comment below, which says it defaults to true. Then I leave it to the assertion to pick it up. Realistically, perl is multithreaded on almost all platforms that Nix supports.
