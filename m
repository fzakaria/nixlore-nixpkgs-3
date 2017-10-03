From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update cargo builder to fetch registry dynamically.
Date: Tue, 03 Oct 2017 11:22:32 +0000
Message-ID: <27964.rc142374593@nixpkgs.nixlore.dev>
In-Reply-To: <27964.rc131548016@nixpkgs.nixlore.dev>
References: <27964@nixpkgs.nixlore.dev> <27964.rc131548016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27964#discussion_r142374593
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/cargo-local-registry.nix b/pkgs/build-support/rust/cargo-local-registry.nix
> @@ -0,0 +1,33 @@
> +{ fetchurl, stdenv }:
> +
> +let
> +  version = "0.1.4";
> +  platform =
> +    if stdenv.system == "x86_64-linux"

@Mic92 As far as i can tell there is currently no support for rust bootstrap for aarch64 either? There are aarch64 builds available on the official [rust installer page](https://www.rust-lang.org/en-US/other-installers.html). Adding a binaries for aarch64 to upstream `cargo-local-registry` would be easy tough.

@kevincox I was working on something similar but based on [cargo-vendor](https://github.com/alexcrichton/cargo-vendor).  Not sure yet which one is better suited but according to the authore (which is the same for both) `cargo-vendor` is getting more attention at the moment.
