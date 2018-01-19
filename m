From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Fri, 19 Jan 2018 12:05:00 +0000
Message-ID: <33980.rc162605204@nixpkgs.nixlore.dev>
In-Reply-To: <33980.rc162582255@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev> <33980.rc162582255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#discussion_r162605204
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
> @@ -297,9 +297,15 @@ in
> [...]
> +      "buildDependencies" "dependencies" "features"
> +      "crateName" "version" "build" "authors" "colors"
> +    ];
> +    extraDerivationAttrs = lib.filterAttrs (n: v: ! lib.elem n processedAttrs) crate;
>      buildInputs_ = buildInputs;
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (rec {

Forgot about that. You are right.
