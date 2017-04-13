From: "canndrew" <canndrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hivemind: init at git-2017-04-13
Date: Thu, 13 Apr 2017 08:42:37 +0000
Message-ID: <24867.rc111338315@nixpkgs.nixlore.dev>
In-Reply-To: <24867.rc111334880@nixpkgs.nixlore.dev>
References: <24867@nixpkgs.nixlore.dev> <24867.rc111334880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24867#discussion_r111338315
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/hivemind.nix b/pkgs/applications/altcoins/hivemind.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, openssl, db48, boost
> +, zlib, miniupnpc, qt4, utillinux, protobuf, qrencode, libevent
> +, withGui }:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +  name = "hivemind" + (toString (optional (!withGui) "d")) + "-" + version;
> +  version = "git-2017-04-13";

> We use `unstable` as a suffix instead of `git` per convention to denote unreleased versions.

Thanks, fixed.

> Is their a good reason not to use a released version?

Just that the full network hasn't launched yet, so at the moment this package is only useful to testers and developers.
