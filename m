From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sun, 31 May 2020 18:18:48 +0000
Message-ID: <82342.rc432971164@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r432971164
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -75,6 +75,69 @@ pkgs.rustPlatform.buildRustPackage {
> [...]
> +### Running package tests
> +
> +When using `buildRustPackage`, the `checkPhase` is enabled by default and runs
> +`cargo test` on the package to build. To make sure that we don't compile the
> +sources twice and to actually test the artifacts that will be used at runtime, 
> +the tests will be ran in the `release` mode by default.
> +
> +However, in some cases the test-suite of a package doesn't work properly in the

I think it should be noted explicitly that using `checkType = "debug";` will compile two times -- in release mode for the actual package, and in debug mode for testing (as was happening before this change).

e.g. "NOTE: This will cause two compilations -- one in `release` mode for the package itself, and one in `debug` mode for the tests." or something.
