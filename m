From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Fri, 19 Jan 2018 12:30:06 +0000
Message-ID: <33980.rc162609661@nixpkgs.nixlore.dev>
In-Reply-To: <33980.rc162605719@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev> <33980.rc162605719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#discussion_r162609661
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
> @@ -297,9 +297,15 @@ in
> [...]
>  
>  let crate = crate_ // (lib.attrByPath [ crate_.crateName ] (attr: {}) crateOverrides crate_);
> +    processedAttrs = [
> +      "src" "buildInputs" "crateBin" "crateLib" "libName" "libPath"
> +      "buildDependencies" "dependencies" "features"
> +      "crateName" "version" "build" "authors" "colors"
> +    ];
> +    extraDerivationAttrs = lib.filterAttrs (n: v: ! lib.elem n processedAttrs) crate;

When users set these fields in `crateOverrides`, the overrides become part of `crate`, and will have some meaning in the body. They're not being silently ignored. I agree it's potentially confusing that setting `crateBin` doesn't pass through without being transformed, or that `features` is renamed and transformed to `crateFeatures`, but they do make it through in some expression.
