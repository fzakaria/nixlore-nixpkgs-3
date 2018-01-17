From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Wed, 17 Jan 2018 20:37:44 +0000
Message-ID: <33980.rc162171658@nixpkgs.nixlore.dev>
In-Reply-To: <33980.rc162138264@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev> <33980.rc162138264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#discussion_r162171658
X-GitHub-Login: Mic92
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

Agreed.
