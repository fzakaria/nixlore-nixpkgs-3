From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvb_apps: fix broken package
Date: Sun, 31 May 2020 10:57:58 +0000
Message-ID: <89023.rc432934712@nixpkgs.nixlore.dev>
In-Reply-To: <89023.rc432931010@nixpkgs.nixlore.dev>
References: <89023@nixpkgs.nixlore.dev> <89023.rc432931010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89023#discussion_r432934712
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dvb-apps/default.nix b/pkgs/applications/video/dvb-apps/default.nix
> @@ -1,14 +1,21 @@
> -{ stdenv, fetchurl, perl }:
> +{ stdenv, fetchurl, perl, pkgsi686Linux }:
>  
> -stdenv.mkDerivation {
> -  name = "dvb-apps-7f68f9c8d311";
> +pkgsi686Linux.stdenv.mkDerivation {

It is `0003-handle-static-shared-only-build.patch` which causes that problem. If you remove that patch it compiles with `stdenv.mkDerivation`. We do not really need that patch anyway. It would be nice if the build system honors static/shared but it does not hurt here to have both static and shared libs in the same output..
