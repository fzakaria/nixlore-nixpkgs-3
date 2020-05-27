From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Wed, 27 May 2020 17:52:27 +0000
Message-ID: <82342.rc431333011@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r431333011
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -75,6 +75,72 @@ pkgs.rustPlatform.buildRustPackage {
> [...]
>  ```
>  
> +### Running package tests
> +
> +When using `buildRustPackage`, the `checkPhase` is enabled by default and runs
> +`cargo test` on the package to build. To make sure that we don't compile the
> +sources twice and to actually test the artifacts that will be used after that, 
> +the tests will be ran in the `release`-mode by default.

```suggestion
the tests will be ran in the `release` mode by default.
```
