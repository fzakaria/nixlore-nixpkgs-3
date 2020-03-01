From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gitlab v12.8
Date: Sun, 01 Mar 2020 06:26:35 +0000
Message-ID: <81057.rc386081109@nixpkgs.nixlore.dev>
In-Reply-To: <81057.patch.1b4b45d871a4@nixpkgs.nixlore.dev>
References: <81057@nixpkgs.nixlore.dev> <81057.patch.1b4b45d871a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81057#discussion_r386081109
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/git2/0.27.nix b/pkgs/development/libraries/git2/0.27.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, python
> +, zlib, libssh2, openssl, http-parser, curl
> +, libiconv, Security
> +}:
> +
> +stdenv.mkDerivation rec {

can you just do a `libgit2_0_27 = libgit.overrideAtts…` inside a `let` expression inside `gitaly/default.nix`, that simply overwrites `src`? That way it's clear where this is used, and we avoid duplicating this whole file.
