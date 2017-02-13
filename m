From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepalived: 1.2.19 -> 1.3.2
Date: Mon, 13 Feb 2017 21:00:41 +0000
Message-ID: <22754.rc100896622@nixpkgs.nixlore.dev>
In-Reply-To: <22754.patch.4ebfc1933563@nixpkgs.nixlore.dev>
References: <22754@nixpkgs.nixlore.dev> <22754.patch.4ebfc1933563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22754#discussion_r100896622
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/keepalived/default.nix b/pkgs/tools/networking/keepalived/default.nix
> @@ -1,34 +1,20 @@
> [...]
> +{ stdenv, fetchurl, pkgconfig, openssl }:
>  
>  stdenv.mkDerivation rec {
> -  name = "keepalived-1.2.19";
> +  name = "keepalived-${version}";
> +  version = "1.3.2";
>  
>    src = fetchurl {

fetchFromGitHub may be a better option here since it is more specialized.
