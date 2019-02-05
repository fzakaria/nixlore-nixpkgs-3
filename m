From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: 1.99.1 -> 2.6.2
Date: Tue, 05 Feb 2019 11:42:05 +0000
Message-ID: <55171.rc253829531@nixpkgs.nixlore.dev>
In-Reply-To: <55171.rc253395471@nixpkgs.nixlore.dev>
References: <55171@nixpkgs.nixlore.dev> <55171.rc253395471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55171#discussion_r253829531
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
> @@ -1,26 +1,39 @@
> -{ stdenv, fetchurl, recode }:
> +{ stdenv, fetchurl, cmake, recode, perl }:
>  
> +let srcs = {
> +      fortune = fetchurl {
> +        url = https://github.com/shlomif/fortune-mod/archive/fortune-mod-2.6.2.tar.gz;

The suggestion above still holds. If you exchange the version number with a variable the auto updater can make an attempt to bump the version (you may need to put quotes around the url for it to work).
