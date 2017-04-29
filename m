From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sat, 29 Apr 2017 18:19:26 +0000
Message-ID: <24733.rc114058856@nixpkgs.nixlore.dev>
In-Reply-To: <24733.rc110538273@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev> <24733.rc110538273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#discussion_r114058856
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -0,0 +1,107 @@
> +{ lib, callPackage, fetchurl, fetchFromGitHub }:
> +
> +let common = opts: callPackage (import ./common.nix opts); in

Given the length of both files, I doubt that keeping them together simplifies things, to be honest
