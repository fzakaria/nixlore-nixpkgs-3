From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Mon, 25 Nov 2019 08:40:05 +0000
Message-ID: <73819.rc350044746@nixpkgs.nixlore.dev>
In-Reply-To: <73819.rc348543491@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.rc348543491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r350044746
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -1,11 +1,11 @@
>  { config, lib, stdenv, fetchurl, pkgs, buildPackages, callPackage
> -, enableThreading ? stdenv ? glibc, coreutils, makeWrapper
> +, enableThreading ? true, coreutils, makeWrapper

What do you think about removing the assertion altogether? Perl can be multithreaded on all platforms Nix supports, except in a special case of bootstrapping. Thus, I'd suggest defaulting to `true` on `enableThreading` and removing the assertion.
