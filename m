From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picat: 1.9 -> 2.7
Date: Sat, 09 Nov 2019 04:37:43 +0000
Message-ID: <73068.rc344428739@nixpkgs.nixlore.dev>
In-Reply-To: <73068.patch.4060d27b43ff@nixpkgs.nixlore.dev>
References: <73068@nixpkgs.nixlore.dev> <73068.patch.4060d27b43ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73068#discussion_r344428739
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/picat/default.nix b/pkgs/development/compilers/picat/default.nix
> @@ -1,27 +1,29 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, fetchurl, zlib, gcc7Stdenv }:
>  
> -stdenv.mkDerivation {
> -  name = "picat-1.9-4";
> +gcc7Stdenv.mkDerivation {

please move this to all-packages.nix, and just do:
```
  package = callPackage ../../../.nix {
    stdenv = gcc7Stdenv;
  };
```
```suggestion
stdenv.mkDerivation {
```
