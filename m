From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update cargo builder to fetch registry dynamically.
Date: Sun, 06 Aug 2017 17:22:56 +0000
Message-ID: <27964.rc131548016@nixpkgs.nixlore.dev>
In-Reply-To: <27964.patch.5be1f3209520@nixpkgs.nixlore.dev>
References: <27964@nixpkgs.nixlore.dev> <27964.patch.5be1f3209520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27964#discussion_r131548016
X-GitHub-Login: Mic92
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

We will also need `aarch64`. Maybe we can work-around getting cargo build in bootstrap phase without this package and build `cargo-local-registry` from source.
