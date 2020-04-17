From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemfd: init at 0.3.0
Date: Fri, 17 Apr 2020 21:33:28 +0000
Message-ID: <85461.rc410480481@nixpkgs.nixlore.dev>
In-Reply-To: <85461.rc410476881@nixpkgs.nixlore.dev>
References: <85461@nixpkgs.nixlore.dev> <85461.rc410476881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85461#discussion_r410480481
X-GitHub-Login: arianvp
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

This is debated; see https://github.com/NixOS/nixpkgs/issues/84826
