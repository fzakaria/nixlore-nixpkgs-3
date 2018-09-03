From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage, fetchcargo: optionally use the real config from cargo vendor
Date: Mon, 03 Sep 2018 08:35:47 +0000
Message-ID: <45889.rc214612696@nixpkgs.nixlore.dev>
In-Reply-To: <45889.patch.c90de4c48d0d@nixpkgs.nixlore.dev>
References: <45889@nixpkgs.nixlore.dev> <45889.patch.c90de4c48d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45889#discussion_r214612696
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -64,6 +65,14 @@ When the `Cargo.lock`, provided by upstream, is not in sync with the
> [...]
>  
> +The `useRealVendorConfig` parameter tells cargo-vendor to include a Cargo
> +configuration file in the fetched dependencies. This will fix problems with
> +projects, where Crates are downloaded from non-crates.io sources. Please note,
> +that currently this parameter defaults to `false` only due to compatibility
> +reasons, as setting this to `true` requires a change in `cargoSha256`.
> +Eventually this distinction will be deprecated, so please always set
> +`useRealVendorConfig` to `true` and make sure to recompute the `cargoSha256`.

For this to become the default I would like to see our own script generating `.cargo/config` to avoid breaking checksums. `cargo-vendor`'s output is not supposed to be stable: https://github.com/NixOS/nixpkgs/pull/34034/files#r162713377
That's why I would not set it by default.
