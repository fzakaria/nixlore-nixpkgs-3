From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: wrap bindgen to find header files in a nix-shell
Date: Tue, 28 Aug 2018 16:24:03 +0000
Message-ID: <45330.rc213382422@nixpkgs.nixlore.dev>
In-Reply-To: <45330.rc213378627@nixpkgs.nixlore.dev>
References: <45330@nixpkgs.nixlore.dev> <45330.rc213378627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45330#discussion_r213382422
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
> @@ -13,23 +11,54 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  buildInputs = [ libclang ];
> +
> +  propagatedBuildInputs = [ clang ]; # to populate NIX_CXXSTDLIB_COMPILE
> +
> +  patches = [
> +    # https://github.com/rust-lang-nursery/rust-bindgen/pull/1376
> +    (fetchpatch {
> +      url = https://github.com/rust-lang-nursery/rust-bindgen/pull/1376/commits/c8b5406f08af82a92bf8faf852c21ba941d9c176.patch;

apparently https://github.com/nixos/nixpkgs/commit/db096988b8c.patch is still available
