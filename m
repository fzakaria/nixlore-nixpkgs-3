From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: enabling cross-compilation of Rust code
Date: Sat, 13 Oct 2018 17:48:43 +0000
Message-ID: <47976.rc224966973@nixpkgs.nixlore.dev>
In-Reply-To: <47976.patch.994d97f08b76@nixpkgs.nixlore.dev>
References: <47976@nixpkgs.nixlore.dev> <47976.patch.994d97f08b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47976#discussion_r224966973
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
> @@ -13,6 +13,17 @@
> [...]
>              (["-C codegen-units=1"] ++ extraRustcOpts);
>          rustcMeta = "-C metadata=${metadata} -C extra-filename=-${metadata}";
> +
> +    # Some platforms have different names for rustc.
> +    rustPlatform =
> +      with stdenv.hostPlatform.parsed;
> +      let cpu_ = if cpu.name == "armv7a" then "armv7"
> +                 else cpu.name;

I'd rather have a fixed and known-to-work name mapping instead of such hardcoded special cases.
