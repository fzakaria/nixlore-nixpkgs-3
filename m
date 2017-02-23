From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial commit of HaLVM support
Date: Thu, 23 Feb 2017 08:04:15 +0000
Message-ID: <23097.rc102657386@nixpkgs.nixlore.dev>
In-Reply-To: <23097.r23417071@nixpkgs.nixlore.dev>
References: <23097@nixpkgs.nixlore.dev> <23097.r23417071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23097#discussion_r102657386
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halvm/convert-profile.nix b/pkgs/development/compilers/halvm/convert-profile.nix
> @@ -0,0 +1,14 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +with pkgs;
> +stdenv.mkDerivation {
> +   name = "convert-profile";

You need a version in the derivation name, otherwise updates won't work.
