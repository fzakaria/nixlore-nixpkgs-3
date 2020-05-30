From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sat, 30 May 2020 18:22:25 +0000
Message-ID: <82342.rc432876071@nixpkgs.nixlore.dev>
In-Reply-To: <82342.rc429656424@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.rc429656424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r432876071
X-GitHub-Login: Ma27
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

> I think "to actually test the artifacts that will be used" is a bit unnecessary. What else would cargo test be testing? 

The build artifacts from the `debug` mode (i.e. without optimizations etc.).
