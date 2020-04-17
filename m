From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemfd: init at 0.3.0
Date: Fri, 17 Apr 2020 21:35:13 +0000
Message-ID: <85461.rc410481155@nixpkgs.nixlore.dev>
In-Reply-To: <85461.rc410476881@nixpkgs.nixlore.dev>
References: <85461@nixpkgs.nixlore.dev> <85461.rc410476881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85461#discussion_r410481155
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/systemfd/default.nix b/pkgs/development/tools/systemfd/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, lib, fetchgit, darwin, buildPlatform
> +, buildRustCrate, buildRustCrateHelpers, defaultCrateOverrides }:
> +
> +((import ./Cargo.nix {
> +  inherit lib buildPlatform buildRustCrate buildRustCrateHelpers fetchgit;
> +  cratesIO = import ./crates-io.nix { inherit lib buildRustCrate buildRustCrateHelpers; };

Nope, it doesn't work because of some incompatibility with the `Cargo.toml`/`Cargo.lock` files. Also I don't want to use `rustPlatform.buildRustPackage` since it abuses IFD.
