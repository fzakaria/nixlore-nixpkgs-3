From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.22.1 -> 0.23.2
Date: Wed, 10 Apr 2019 12:40:33 +0000
Message-ID: <59246.rc273936444@nixpkgs.nixlore.dev>
In-Reply-To: <59246.patch.aa0d99141bdc@nixpkgs.nixlore.dev>
References: <59246@nixpkgs.nixlore.dev> <59246.patch.aa0d99141bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59246#discussion_r273936444
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, zlib, pkgconfig, ncurses
> +{ stdenv, lib, fetchFromGitHub, which, sqlite, lua5_1, perl, python37, zlib, pkgconfig, ncurses, curl

- please use `python3` instead of `python37` to allow for future upgrades
- Why did you add `curl` here? It's not used anywhere below.
