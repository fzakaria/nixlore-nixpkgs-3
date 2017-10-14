From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Sat, 14 Oct 2017 21:08:11 +0000
Message-ID: <30419.rc144703648@nixpkgs.nixlore.dev>
In-Reply-To: <30419.patch.a322afcb90f2@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev> <30419.patch.a322afcb90f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#discussion_r144703648
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig
> +{ stdenv, lib, cctools, fetchgit, fetchFromGitHub, gn, ninja, python, glib, pkgconfig

Curious what you need `cctools` for here, since most of its tools should be in scope already from the `stdenv`. Not saying you don't but it surprises me!
