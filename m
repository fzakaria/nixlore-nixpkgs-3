From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sun, 16 Feb 2020 10:16:07 +0000
Message-ID: <80262.rc379891602@nixpkgs.nixlore.dev>
In-Reply-To: <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev> <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#discussion_r379891602
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -53,10 +53,12 @@ all crate sources of this package. Currently it is obtained by inserting a
> [...]
> -added in `cargoPatches` will also be prepended to the patches in `patches` at
> -build-time.
> +Per the instructions in the [Cargo Book](https://doc.rust-lang.org/cargo/guide/cargo-toml-vs-cargo-lock.html)
> +best practices guide, Rust applications should always commit the `Cargo.lock`
> +file in git to ensure a reproducible build. However, a few packages do not, and
> +Nix depends on this file, so if it missing you can use `cargoPatches` to apply
> +it in the `patchPhase`. Consider sending a PR upstream with a note to the
> +maintainer describing why it's important to include in the application.

Aside from helping us out by letting us delete custom patches, it's also in the best interests of users/maintainers to provide a reproducible binary build and explicitly called out in the Rust/Cargo guides, so I'd imagine most maintainers would be receptive to a PR on this one.  Always worth a shot at least, particularly since `cargoPatches` already requires us to express it in patch form!
