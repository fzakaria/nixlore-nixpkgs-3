From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.mosh: refactor
Date: Fri, 08 Jun 2018 18:43:01 +0000
Message-ID: <41375.rc194148612@nixpkgs.nixlore.dev>
In-Reply-To: <41375.rc194145138@nixpkgs.nixlore.dev>
References: <41375@nixpkgs.nixlore.dev> <41375.rc194145138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41375#discussion_r194148612
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
> @@ -1,5 +1,6 @@
> -{ stdenv, fetchurl, zlib, protobuf, ncurses, pkgconfig, IOTty
> -, makeWrapper, perl, openssl, autoreconfHook, openssh, bash-completion }:
> +{ lib, stdenv, fetchurl, zlib, protobuf, ncurses, pkgconfig, IOTty
> +, makeWrapper, perl, openssl, autoreconfHook, openssh, bash-completion
> +, libutempter, withUtempter ? true }:

thanks :) let's see if the borg builds correctly and then I'll squash this for merging :)
