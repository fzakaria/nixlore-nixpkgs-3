From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] WIP: Python packages cleanup
Date: Sun, 29 Oct 2017 09:18:13 +0000
Message-ID: <30919.rc147574980@nixpkgs.nixlore.dev>
In-Reply-To: <30919.patch.bb50ae9807be@nixpkgs.nixlore.dev>
References: <30919@nixpkgs.nixlore.dev> <30919.patch.bb50ae9807be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30919#discussion_r147574980
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload/default.nix b/pkgs/applications/networking/pyload/default.nix
> @@ -1,5 +1,12 @@
> -{ stdenv, fetchFromGitHub, fetchpatch, pythonPackages, gocr, unrar, rhino, spidermonkey }:
> -pythonPackages.buildPythonApplication rec {
> +{ stdenv, fetchFromGitHub, fetchpatch, pythonPackages, gocr, unrar, rhino, spidermonkey
> +, pkgs }:
> +
> +let
> +  beautifulsoup = pythonPackages.callPackage ./beautifulsoup.nix {

Forgot to include this file?
