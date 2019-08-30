From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: update for the Qt5 change (#65399)
Date: Fri, 30 Aug 2019 04:51:27 +0000
Message-ID: <67727.rc319355778@nixpkgs.nixlore.dev>
In-Reply-To: <67727.patch.3d5144a554b4@nixpkgs.nixlore.dev>
References: <67727@nixpkgs.nixlore.dev> <67727.patch.3d5144a554b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67727#discussion_r319355778
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, fetchFromGitHub, python3, python3Packages, zbar, secp256k1
> +{ stdenv, fetchurl, fetchFromGitHub, qt5, python3, python3Packages, zbar, secp256k1
>  , enableQt ? !stdenv.isDarwin

Is there any purpose left for `enableQt`? Seems like some of what is done here needs to be conditional on this flag, if it is to be retained.
