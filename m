From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Wed, 17 Jan 2018 18:24:11 +0000
Message-ID: <33980.rc162137275@nixpkgs.nixlore.dev>
In-Reply-To: <33980.rc162091292@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev> <33980.rc162091292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#discussion_r162137275
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
> @@ -332,6 +332,9 @@ stdenv.mkDerivation rec {
>      libName = if crate ? libName then crate.libName else crate.crateName;
>      libPath = if crate ? libPath then crate.libPath else "";
>  
> +    # TODO: the documentation suggests this works, is this necessary?
> +    preBuild = if lib.hasAttr "preBuild" crate then crate.preBuild else "";

If I remember correctly, my intention was to allow the user to override the derivation with standard Nix functions, but having multiple ways of doing this is not too bad. Wouldn't it look better with an inherit of multiple attributes instead of this extra line?
