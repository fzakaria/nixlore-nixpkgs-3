From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adds cdpfgl programs into nix.
Date: Thu, 12 Oct 2017 09:18:49 +0000
Message-ID: <30291.rc144235096@nixpkgs.nixlore.dev>
In-Reply-To: <30291@nixpkgs.nixlore.dev>
References: <30291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30291#discussion_r144235096
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/cdpfgl/default.nix b/pkgs/applications/backup/cdpfgl/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchurl, pkgconfig, intltool, glib, sqlite, jansson, 
> +  libmicrohttpd, curl}:
> +
> +stdenv.mkDerivation rec {
> +  name = "cdpfgl-${version}";
> +  version = "0.0.11"; 
> +
> +  buildInputs = [ pkgconfig intltool glib sqlite jansson libmicrohttpd curl ];

pkgconfig should go into nativeBuildInputs.
