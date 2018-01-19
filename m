From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Fri, 19 Jan 2018 10:51:23 +0000
Message-ID: <33980.rc162591986@nixpkgs.nixlore.dev>
In-Reply-To: <33980.rc162582255@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev> <33980.rc162582255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#discussion_r162591986
X-GitHub-Login: thefloweringash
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

As is, I don't think this is possible. If the `crateOverrides` includes `buildInputs`, that will merged on top of the attribute passed set to `mkDerivation` then the rust and ncurses inputs will be lost. We could rename the attribute in crate overrides to be `extraBuildInputs` to be less surprising, or use a different composition that lets `crateOverrides` read more of the context it's updating, so it can explicitly append or replace the value as appropriate.
