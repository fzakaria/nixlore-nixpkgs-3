From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustfmt: use the src as defined by the git submodule in rust
Date: Fri, 16 Aug 2019 16:09:55 +0000
Message-ID: <66713.rc314789124@nixpkgs.nixlore.dev>
In-Reply-To: <66713.patch.4e5d4d5509f1@nixpkgs.nixlore.dev>
References: <66713@nixpkgs.nixlore.dev> <66713.patch.4e5d4d5509f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66713#discussion_r314789124
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -0,0 +1,89 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  name = "rustfmt-${version}";
> +  inherit (rustc) version src;
> +
> +  # the rust source tarball already has all the dependencies vendored, no need to fetch them again
> +  cargoVendorDir = "vendor";
> +  preBuild = "pushd src/tools/rustfmt";
> +  postBuild = "popd";

This causes the checkPhase to test rustc instead of rustfmt. This might be the causes of the errors you encountered.
