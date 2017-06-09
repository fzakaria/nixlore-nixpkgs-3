From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: reinit at 1.0.8
Date: Fri, 09 Jun 2017 00:40:22 +0000
Message-ID: <23985.rc121029056@nixpkgs.nixlore.dev>
In-Reply-To: <23985.rc120934252@nixpkgs.nixlore.dev>
References: <23985@nixpkgs.nixlore.dev> <23985.rc120934252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23985#discussion_r121029056
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/zcash/default.nix b/pkgs/applications/altcoins/zcash/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, libsodium, fetchFromGitHub, wget, pkgconfig, autoreconfHook, openssl, db62, boost
> +, zlib, gtest, gmock, miniupnpc, callPackage, gmp, qt4, utillinux, protobuf, qrencode, libevent
> +, withGui }:
> +
> +let snark        = callPackage ./snark { inherit boost openssl; };

Sorry if I'm not understanding you clearly, what's the reason for not adding `snark` to `nixpkgs` top-level? If it would be useful outside of `zcash` then it would be nice to be able to use it without needing `zcash`. I might not be understanding the dependency between these two so ignore me if that's the case.
