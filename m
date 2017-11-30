From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 13:14:57 +0000
Message-ID: <31150.rc154070918@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154070918
X-GitHub-Login: grahamc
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

The ruby infrastructure exposes this file as a package attribute. Can you do the same, and use that example? That way, `nixpkgs` can be overridden without having to actually replace the entry in the NIX_PATH.
