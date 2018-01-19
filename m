From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: Build from source using carnix
Date: Fri, 19 Jan 2018 12:15:23 +0000
Message-ID: <33980.rc162606964@nixpkgs.nixlore.dev>
In-Reply-To: <33980.rc162605719@nixpkgs.nixlore.dev>
References: <33980@nixpkgs.nixlore.dev> <33980.rc162605719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33980#discussion_r162606964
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

The intent here was to remove only the attributes that had a special interpretation in the body below. All of these are valid to set. Re-reading, I think I could simplify colors, build, libName and libPath.
