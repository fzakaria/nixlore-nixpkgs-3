From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsdcc: init at unstable-2018-02-24
Date: Sat, 10 Mar 2018 14:37:08 +0000
Message-ID: <35463.rc173624046@nixpkgs.nixlore.dev>
In-Reply-To: <35463.rc171417464@nixpkgs.nixlore.dev>
References: <35463@nixpkgs.nixlore.dev> <35463.rc171417464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35463#discussion_r173624046
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sdcc/zsdcc.nix b/pkgs/development/compilers/sdcc/zsdcc.nix
> @@ -0,0 +1,48 @@
> +{ stdenv, sdcc, fetchFromGitHub, ... }:
> +# https://www.z88dk.org/wiki/doku.php?id=temp:front#sdcc1
> +# https://github.com/z88dk/z88dk/blob/master/src/zsdcc/readme.md
> +
> +sdcc.overrideAttrs (oldAttrs: rec {
> +  version = "2018-02-24";
> +  name = "zsdcc-unstable-${version}"; # ${oldAttrs.version}

there is no release of zsdcc, and it's not target end users, but users of z88dk that wants to work with new clibs.
