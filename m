From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openresty: 1.9.3.1 -> 1.13.6.1
Date: Sun, 04 Mar 2018 14:28:11 +0000
Message-ID: <36289.rc172050515@nixpkgs.nixlore.dev>
In-Reply-To: <36289.patch.dc8f6337bc6c@nixpkgs.nixlore.dev>
References: <36289@nixpkgs.nixlore.dev> <36289.patch.dc8f6337bc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36289#discussion_r172050515
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
> @@ -1,25 +1,32 @@
> -{ stdenv, fetchurl, fetchgit, openssl, zlib, pcre, libxml2, libxslt, gd, geoip
> -, perl }:
> +{ stdenv, fetchurl, fetchgit, openssl, zlib, pcre, postgresql, libxml2, libxslt,
> +gd, geoip, perl }:
>  
>  assert stdenv.isLinux;

This line can be removed. `meta.platforms` is enough.
