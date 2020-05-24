From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sun, 24 May 2020 17:25:07 +0000
Message-ID: <82342.rc429657649@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r429657649
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -75,6 +75,72 @@ pkgs.rustPlatform.buildRustPackage {
> [...]
> +
> +Please check however if it's possible to disable a problematic subset of the
> +test-suite and leave comment which explains why that's needed.
> +
> +### Building a package in the `debug` mode
> +
> +By default, `buildRustPackage` will use the `release`-mode for building. If a package
> +should be built in the `debug`-mode however, it can be configured like this:

```suggestion
### Building a package in `debug` mode

By default, `buildRustPackage` will use `release` mode for builds. If a package
should be built in `debug` mode, it can be configured like so:
```
