From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.22.1 -> 0.23.2
Date: Wed, 10 Apr 2019 20:12:20 +0000
Message-ID: <59275.rc274136665@nixpkgs.nixlore.dev>
In-Reply-To: <59275.rc274121184@nixpkgs.nixlore.dev>
References: <59275@nixpkgs.nixlore.dev> <59275.rc274121184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59275#discussion_r274136665
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,29 +1,36 @@
> -{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, zlib, pkgconfig, ncurses
> +{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, zlib, pkgconfig, ncurses, python, pythonPackages

you can use `python.pkgs.pyyaml` in `nativeBuildInputs` so you only need `python` as a parameter here.
