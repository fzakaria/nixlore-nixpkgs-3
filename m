From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.9.8 -> 2.9.9; rusty-v8: 150.4.0 -> 158.0.0
Date: Fri, 25 Dec 2026 18:05:00 +0000
Message-ID: <600794.rc5056437452@nixpkgs.nixlore.dev>
In-Reply-To: <600794.patch.7bcf6c502001@nixpkgs.nixlore.dev>
References: <600794@nixpkgs.nixlore.dev> <600794.patch.7bcf6c502001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600794#discussion_r5056437452
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
> @@ -132,11 +132,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          "rustc_version=\"${rustc.version}\""
>          "rust_sysroot_absolute=\"${rustToolchain}\""
>          "rust_bindgen_root=\"${rustToolchain}\""
> +        "v8_metagen_libclang_so=\"${lib.getLib llvmPackages.libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}\""
> +        "v8_metagen_libclang_bindings_dir=\"${llvmPackages.libclang.src}/clang/bindings/python\""
> +        # nixpkgs' rustc stdlib 1.99 still depends on these, unlike upstream's 1.100.

I think latest master is on 1.100 now
