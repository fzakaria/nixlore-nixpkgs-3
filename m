From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Tue, 03 Oct 2017 22:57:23 +0000
Message-ID: <30068.rc142545532@nixpkgs.nixlore.dev>
In-Reply-To: <30068.patch.8b362957c768@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev> <30068.patch.8b362957c768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#discussion_r142545532
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libroxml/default.nix b/pkgs/development/libraries/libroxml/default.nix
> @@ -0,0 +1,16 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {
> +  name = "libroxml-2.3.0";
> +  src = fetchurl {
> +    url = "http://download.libroxml.net/pool/v2.x/libroxml-2.3.0.tar.gz";

For the last part of the URL you can just do `${name}.tar.gz` if you'd like (for example to have slightly less things to change if you ever update it). You will need to do `stdenv.mkDerivation rec {` for that though.
