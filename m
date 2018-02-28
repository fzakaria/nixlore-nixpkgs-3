From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsdcc: init at unstable-2018-02-24
Date: Wed, 28 Feb 2018 23:15:18 +0000
Message-ID: <35463.rc171417464@nixpkgs.nixlore.dev>
In-Reply-To: <35463.patch.73004032b57b@nixpkgs.nixlore.dev>
References: <35463@nixpkgs.nixlore.dev> <35463.patch.73004032b57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35463#discussion_r171417464
X-GitHub-Login: bjornfor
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

I'm not happy about packaging unstable versions. To me, that means it's not ready for Nixpkgs / end users.
