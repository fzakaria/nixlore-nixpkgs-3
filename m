From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 17:31:21 +0000
Message-ID: <31150.rc154146690@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc154070918@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc154070918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154146690
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,154 @@ checksum can be then take from the failed build.
> [...]
> +`<nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix>`.
> +
> +Starting from that file, one can add more overrides, to add features
> +or build inputs, as follows:
> +
> +```
> +let
> +  defaultOverrides = callPackage <nixpkgs/pkgs/build-support/rust/defaultCrateOverrides.nix> {};

This is already the case: https://github.com/NixOS/nixpkgs/pull/31150/files#diff-036410e9211b4336186fc613f7200b12R6224
It is a package in the all-packages namespace.
Just the documentation should be updated to use it instead of using `callPackage`.
