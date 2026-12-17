From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 22:37:02 +0000
Message-ID: <595697.rc4970211425@nixpkgs.nixlore.dev>
In-Reply-To: <595697.rc4966510396@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.rc4966510396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4970211425
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223702.N6PNu47GzIka9YgIH1TQnhtiI6Rau74SV3bZiw1bB4w@z>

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

The vstd build is a separate `cargo-verus` call in `postBuild`, `cargoBuildFlags` and the release default don't apply to it.
