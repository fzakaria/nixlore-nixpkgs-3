From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 17:44:07 +0000
Message-ID: <595697.rc4966510396@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.f58b04995710@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.f58b04995710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4966510396
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217174407.bESf7r9q-VkfFDZwOkd1OyfWLBvmLD4aTX7hV1cuIkw@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install_name_tool -add_rpath "${rustc.unwrapped}/lib" target-verus/release/rust_verify
> +  ''
> +  + ''
> +    ln -s ${lib.getExe z3'} z3
> +    CARGO=${lib.getExe cargo} target-verus/release/cargo-verus build --release --offline \
> +      --manifest-path vstd/Cargo.toml

These are cargo build flags and you're already using the `cargoBuildFlags` attribute. Why these build flags aren't included in there? despite that, according to the [docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#running-package-tests-running-package-tests), that's already the default.
