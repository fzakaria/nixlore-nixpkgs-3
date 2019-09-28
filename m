From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-mpd: init at 1.1.0
Date: Sat, 28 Sep 2019 18:38:46 +0000
Message-ID: <69877.rc329321957@nixpkgs.nixlore.dev>
In-Reply-To: <69877.rc329320220@nixpkgs.nixlore.dev>
References: <69877@nixpkgs.nixlore.dev> <69877.rc329320220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69877#discussion_r329321957
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rofi-mpd/default.nix b/pkgs/applications/audio/rofi-mpd/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, python37Packages, fetchFromGitHub, pkgs }:
> +
> +with python37Packages; python37Packages.buildPythonPackage rec {

if this isn't meant to be used by other python package, you should use buildPythonApplication as well :)
