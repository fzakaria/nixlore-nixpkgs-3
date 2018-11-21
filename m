From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Wed, 21 Nov 2018 11:58:51 +0000
Message-ID: <50873.rc235359210@nixpkgs.nixlore.dev>
In-Reply-To: <50873.rc235357055@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev> <50873.rc235357055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#discussion_r235359210
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/open-iscsi/default.nix b/pkgs/os-specific/linux/open-iscsi/default.nix
> @@ -1,26 +1,26 @@
> -{ stdenv, fetchFromGitHub, automake, autoconf, libtool, gettext, utillinux, openisns, openssl, kmod }:
> +{ stdenv, fetchFromGitHub, automake, autoconf, libtool, gettext, utillinux, openisns, openssl, kmod, perl, systemd, pkgconf }:
>  stdenv.mkDerivation rec {
>    name = "open-iscsi-${version}";
> -  version = "2.0-873-${stdenv.lib.substring 0 7 src.rev}";
> +  version = "2.0-877-${stdenv.lib.substring 0 7 src.rev}";

That will also allow the auto updater to pick up future updates.
