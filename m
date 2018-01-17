From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Wed, 17 Jan 2018 18:27:44 +0000
Message-ID: <33980.rc162138264@nixpkgs.nixlore.dev>
In-Reply-To: <33980.patch.be797f7e1c48@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev> <33980.patch.be797f7e1c48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#discussion_r162138264
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/cargo-vendor/default.nix b/pkgs/build-support/rust/cargo-vendor/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pkgconfig, zlib, openssl, libssh2, curl, libgit2,
> +  darwin, libiconv }:
> +
> +let
> +  inherit (darwin.apple_sdk.frameworks) CoreFoundation;
> +in
> +
> +(callPackage ./cargo-vendor.nix {}).cargo_vendor_0_1_13.override {

This can indeed be used in this way, but the intention is to gather all possible crateOverrides in pkgs/build-support/rust/default-crate-overrides.nix instead. The goal is that other users of the same packages won't have to do this again.
