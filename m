From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvb_apps: fix broken package
Date: Sun, 31 May 2020 10:17:32 +0000
Message-ID: <89023.rc432931429@nixpkgs.nixlore.dev>
In-Reply-To: <89023.rc432931010@nixpkgs.nixlore.dev>
References: <89023@nixpkgs.nixlore.dev> <89023.rc432931010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89023#discussion_r432931429
X-GitHub-Login: emanueleperuffo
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

I tried, but it was compiling with errors. This is the only way that worked and I didn't have much time to inspect the issues better.
