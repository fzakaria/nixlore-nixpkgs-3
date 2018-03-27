From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clean up rust.md docs
Date: Tue, 27 Mar 2018 20:49:38 +0000
Message-ID: <35587.rc177567844@nixpkgs.nixlore.dev>
In-Reply-To: <35587.rc177555615@nixpkgs.nixlore.dev>
References: <35587@nixpkgs.nixlore.dev> <35587.rc177555615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35587#discussion_r177567844
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -261,6 +264,43 @@ general. A number of other parameters can be overridden:
> [...]
> +```
> +$ nix-shell --pure
> +$ cargo build
> +$ cargo test
> +```
> +
> +Crates that have the above dependencies will still compile.
> +

Yes, there is a test phase in standard derivations, but I've not implemented that yet in `build-rust-crate.nix`. I suppose I could work on that some day, but not right now. Meanwhile, you could try to add something in `build-rust-crate.nix` to inherit all extra variables one might set in an overrideCrate, such as `RUST_BACKTRACE`.
