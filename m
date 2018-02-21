From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket-minimal: build on darwin
Date: Wed, 21 Feb 2018 19:17:53 +0000
Message-ID: <35285.rc169748003@nixpkgs.nixlore.dev>
In-Reply-To: <35285.rc169744564@nixpkgs.nixlore.dev>
References: <35285@nixpkgs.nixlore.dev> <35285.rc169744564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35285#discussion_r169748003
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -47,9 +48,13 @@ stdenv.mkDerivation rec {
>  
>    FONTCONFIG_FILE = fontsConf;
>    LD_LIBRARY_PATH = libPath;
> -  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.cc.isGNU "-lgcc_s";
> +  NIX_LDFLAGS = stdenv.lib.concatStringsSep " " [
> +    (stdenv.lib.optionalString (stdenv.cc.isGNU && ! stdenv.isDarwin) "-lgcc_s")

It is possible, if you want to for whatever reason, to build this package with gcc7Stdenv, just pass that as the stdenv, and in case you do, you need to not use -lgcc_s.
