From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xv: 0.1.0 -> 0.1.1
Date: Fri, 31 May 2019 20:14:48 +0000
Message-ID: <62138.rc289536321@nixpkgs.nixlore.dev>
In-Reply-To: <62138.patch.aaa1af8dfd91@nixpkgs.nixlore.dev>
References: <62138@nixpkgs.nixlore.dev> <62138.patch.aaa1af8dfd91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62138#discussion_r289536321
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xv/default.nix b/pkgs/tools/misc/xv/default.nix
> @@ -1,21 +1,33 @@
> -{ stdenv, fetchFromGitHub, rustPlatform, ncurses }:
> +{ stdenv, lib, fetchFromGitHub, rustPlatform
> +, ncurses ? null
> +, darwin ? null }:
> +
> +let useNcurses = !stdenv.targetPlatform.isWindows; in

After re-reading the manual sections on cross-compiling and specifying dependencies, I think this is supposed to be `hostPlatform`.
