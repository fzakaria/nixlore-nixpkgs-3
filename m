From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sun, 09 Apr 2017 10:53:41 +0000
Message-ID: <24733.rc110538273@nixpkgs.nixlore.dev>
In-Reply-To: <24733.patch.471acd21d8b0@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev> <24733.patch.471acd21d8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#discussion_r110538273
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -0,0 +1,107 @@
> +{ lib, callPackage, fetchurl, fetchFromGitHub }:
> +
> +let common = opts: callPackage (import ./common.nix opts); in

Please keep common.nix and packages.nix in one file. That keeps life simple.
