From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustfmt: use the src as defined by the git submodule in rust
Date: Fri, 16 Aug 2019 15:22:22 +0000
Message-ID: <66713.rc314769152@nixpkgs.nixlore.dev>
In-Reply-To: <66713.patch.4e5d4d5509f1@nixpkgs.nixlore.dev>
References: <66713@nixpkgs.nixlore.dev> <66713.patch.4e5d4d5509f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66713#discussion_r314769152
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -0,0 +1,89 @@
> +{ stdenv, rustPlatform, rustc, Security }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "rustfmt-${version}";
> +  inherit (rustc) version src;

Maybe use `rustPlatform.rust.rustc` instead of `rustc` ?
