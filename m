From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] misc pkgs: Clean up cross
Date: Wed, 06 Sep 2017 03:54:29 +0000
Message-ID: <29028.rc137166249@nixpkgs.nixlore.dev>
In-Reply-To: <29028.rc137151745@nixpkgs.nixlore.dev>
References: <29028@nixpkgs.nixlore.dev> <29028.rc137151745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29028#discussion_r137166249
X-GitHub-Login: Ericson2314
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

I've done this a few times earlier. On one hand while dependencies may also be broken I can't test the package so I just don't want to rip out functionality. On the other, missing deps was likely to be the reason they were disabled in the first place. When written like this, it's very easy to later make things unconditional if they prove unnecessary.
