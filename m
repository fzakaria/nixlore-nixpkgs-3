From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Wed, 04 Mar 2020 07:44:33 +0000
Message-ID: <80812.rc387493999@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc387343391@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc387343391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r387493999
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
> @@ -125,15 +120,15 @@ stdenv.mkDerivation rec {
>      ++ optionals (!enableClient) [ "--disable-client" ]
>      ++ optionals (!enableDatafiles) [ "--disable-datafiles" ]
>      ++ optionals (enableOpenconnect) [
> -      "--enable-openconnect=builtin"

I haven't found any mention of `=builtin` in the output of `./configure --help`. Hence I figured these configure flags got ignored. I guess this still hasn't bothered the necessary binaries to be used since (e.g) `--with-openconnect=${openconnect}/bin/openconnect` was used as well.
