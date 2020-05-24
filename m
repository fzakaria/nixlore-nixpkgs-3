From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sun, 24 May 2020 17:20:58 +0000
Message-ID: <82342.rc429657301@nixpkgs.nixlore.dev>
In-Reply-To: <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.patch.59e8e7a129c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r429657301
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -75,6 +75,72 @@ pkgs.rustPlatform.buildRustPackage {
> [...]
> +In some cases it's necessary to disable the tests (which can be done by declaring
> +`doCheck = false;`) which is fine in the following cases:
> +
> +* If no tests exist, the `checkPhase` should be explicitly disabled to skip
> +  unnecessary build-steps to speed-up the build.
> +
> +* If tests are highly impure (e.g. due to heavy network usage), it's also fine
> +  disable tests.

```suggestion
* If no tests exist -- the `checkPhase` should be explicitly disabled to skip
  unnecessary build-steps to speed-up the build.

* If tests are highly impure (e.g. due to network usage).
```
