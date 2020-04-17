From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemfd: init at 0.3.0
Date: Fri, 17 Apr 2020 21:23:42 +0000
Message-ID: <85461.rc410476881@nixpkgs.nixlore.dev>
In-Reply-To: <85461.patch.04afb68ad7e1@nixpkgs.nixlore.dev>
References: <85461@nixpkgs.nixlore.dev> <85461.patch.04afb68ad7e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85461#discussion_r410476881
X-GitHub-Login: misuzu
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

Would it not be better to use `rustPlatform.buildRustPackage` instead?
See [ripgrep](https://github.com/NixOS/nixpkgs/blob/35afcc33be6725503ace682d480f648e4727bd91/pkgs/tools/text/ripgrep/default.nix), [rdedup](https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/tools/backup/rdedup/default.nix), [alacritty](https://github.com/NixOS/nixpkgs/blob/40fab12bd5dcd1e07813bcd571509697d0ba9ea5/pkgs/applications/misc/alacritty/default.nix).
