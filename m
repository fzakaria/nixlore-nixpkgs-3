From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial commit of HaLVM support
Date: Thu, 23 Feb 2017 08:03:53 +0000
Message-ID: <23097.rc102657335@nixpkgs.nixlore.dev>
In-Reply-To: <23097.r23417071@nixpkgs.nixlore.dev>
References: <23097@nixpkgs.nixlore.dev> <23097.r23417071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23097#discussion_r102657335
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halvm/openlibm.nix b/pkgs/development/compilers/halvm/openlibm.nix
> @@ -0,0 +1,12 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +with pkgs;
> +stdenv.mkDerivation {
> +  name = "openlibm";

You need a version in the derivation name, otherwise updates won't work.
