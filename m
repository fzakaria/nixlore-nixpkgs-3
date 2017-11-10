From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 13:10:33 +0000
Message-ID: <31150.rc150230663@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150202765@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150202765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150230663
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
> @@ -0,0 +1,35 @@
> +{ lib, fetchurl, unzip }:
> +
> +{ crateName
> +, version
> +, sha256
> +, ... } @ args:
> +
> +lib.overrideDerivation (fetchurl ({

`overrideDerivation` overrides the call to `derivation` whereas `overrideAttrs` overrides the call to `stdenv.mkDerivation`. Its typically relevant if something significant happens between `stdenv.mkDerivation` and `derivation`, which is often the case.
