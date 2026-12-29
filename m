From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 2.9.8 -> 2.9.10; rusty-v8: 150.4.0 -> 158.0.0
Date: Tue, 29 Dec 2026 22:17:25 +0000
Message-ID: <600794.rc5091782444@nixpkgs.nixlore.dev>
In-Reply-To: <600794.rc5056437452@nixpkgs.nixlore.dev>
References: <600794@nixpkgs.nixlore.dev> <600794.rc5056437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600794#discussion_r5091782444
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229221725.k0ewjpEDR2hNszBjWLKNmHPGtf7gInaWF5DzF5tXWNo@z>

> diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
> @@ -132,11 +132,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          "rustc_version=\"${rustc.version}\""
>          "rust_sysroot_absolute=\"${rustToolchain}\""
>          "rust_bindgen_root=\"${rustToolchain}\""
> +        "v8_metagen_libclang_so=\"${lib.getLib llvmPackages.libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}\""
> +        "v8_metagen_libclang_bindings_dir=\"${llvmPackages.libclang.src}/clang/bindings/python\""
> +        # nixpkgs' rustc stdlib 1.99 still depends on these, unlike upstream's 1.100.

The computer (LLM) lied to me. It's not the rustc version but the difference in backtrace support (we have it enabled while upstream disables it).
Comment updated in the newer version.
