From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Wed, 27 May 2020 17:54:13 +0000
Message-ID: <82342.rc431334602@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r431334602
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -75,6 +75,72 @@ pkgs.rustPlatform.buildRustPackage {
> [...]
> +
> +#### Tests relying on the structure of the `target/`-directory
> +
> +Some tests may rely on the structure of the `target/`-directory. Those tests
> +are likely to fail since we use `cargo --target` during build. This means that
> +the artifacts
> +[are stored in `target/<architecture>/release/`](https://doc.rust-lang.org/cargo/guide/build-cache.html)
> +rather than `target/release/`.

```suggestion
rather than in `target/release/`.
```
