From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noti: 3.1.0 -> 3.2.0
Date: Fri, 16 Aug 2019 01:47:14 +0000
Message-ID: <66680.rc314558671@nixpkgs.nixlore.dev>
In-Reply-To: <66680.rc314483224@nixpkgs.nixlore.dev>
References: <66680@nixpkgs.nixlore.dev> <66680.rc314483224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66680#discussion_r314558671
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
> @@ -1,19 +1,23 @@
> [...]
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub
> +, Cocoa ? null }:
>  
> -buildGoPackage rec {
> -  name = "noti-${version}";
> -  version = "3.1.0";
> +let
> +  isDarwin = stdenv.buildPlatform.isDarwin;

Fixed, and thanks for the review!
