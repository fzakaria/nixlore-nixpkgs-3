From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: Clean up cross
Date: Wed, 06 Sep 2017 01:12:53 +0000
Message-ID: <29028.rc137151745@nixpkgs.nixlore.dev>
In-Reply-To: <29028.patch.8babcd4d2b7c@nixpkgs.nixlore.dev>
References: <29028@nixpkgs.nixlore.dev> <29028.patch.8babcd4d2b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29028#discussion_r137151745
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/elinks/default.nix b/pkgs/applications/networking/browsers/elinks/default.nix
> @@ -1,7 +1,10 @@
> [...]
> -, enablePython ? false, python ? null
> +{ stdenv, fetchurl, ncurses, xlibsWrapper, bzip2, zlib, openssl
> +, gpm
> +, # Incompatible licenses, LGPLv3 - GPLv2
> +  enableGuile        ? false,                                         guile ? null
> +, enablePython       ? false,                                         python ? null
> +, enablePerl         ? (stdenv.hostPlatform == stdenv.buildPlatform), perl ? null
> +, enableSpidermonkey ? (stdenv.hostPlatform == stdenv.buildPlatform), spidermonkey_1_8_5 ? null

Ehh. Why was there a need to add these conditionals. If the cross-compilation for this package has been broken for years without anyone noticing, then better to drop the crossAttrs instead of adding conditionals like this (Unless you actually personally want/need this package of course...).
