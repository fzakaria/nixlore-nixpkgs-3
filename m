From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Thu, 18 Jan 2018 04:40:14 +0000
Message-ID: <33980.rc162248393@nixpkgs.nixlore.dev>
In-Reply-To: <33980.rc162091292@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev> <33980.rc162091292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#discussion_r162248393
X-GitHub-Login: thefloweringash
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

I want this to configure the build of one of cargo-vendor's dependencies: libgit2-sys. I don't see how to use the standard Nix functions in this case. If I use `overrideAttrs`, I can produce a derivation for the libgit2-sys that will build but it wouldn't be used as a dependency, since the dependencies are assembled by carnix as part of a `rec` attribute map. If this were configurable like the overall package set, then it would be possible.

Even if it were possible to change the dependency using the standard methods, it seems like this is what `crateOverrides` are for. Any package using libgit2-sys requires this configuration, so crateOverrides should be able to specify more build attributes. I can do the fairly simple thing of `mkDerivation ({ ... } // crate)`, (removing things already processed) or I can whitelist particular attributes, or even make an extra attribute in crateOverrides for this purpose. Which one would you prefer?
