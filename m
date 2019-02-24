From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: enable check
Date: Sun, 24 Feb 2019 22:54:35 +0000
Message-ID: <56315.rc259646002@nixpkgs.nixlore.dev>
In-Reply-To: <56315.rc259639196@nixpkgs.nixlore.dev>
References: <56315@nixpkgs.nixlore.dev> <56315.rc259639196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56315#discussion_r259646002
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
> @@ -1,9 +1,10 @@
> [...]
> +{ stdenv, fetchurl, libiconv, vanilla ? false }:
>  
>  with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
> -  name = "pkg-config-0.29.2";
> +  name = "pkg-config-${version}";
> +  version = "0.29.2";

Can't one use pname for the name-without-version now so we do get the delayed binding?
