From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update cargo builder to fetch registry dynamically.
Date: Tue, 03 Oct 2017 11:26:04 +0000
Message-ID: <27964.rc142375244@nixpkgs.nixlore.dev>
In-Reply-To: <27964.rc131548016@nixpkgs.nixlore.dev>
References: <27964@nixpkgs.nixlore.dev> <27964.rc131548016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27964#discussion_r142375244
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

@kevincox I forget to mention that `cargo-vendor` might be easier to bootstrap soon as it will soon have a tarball with vendored dependencies available. See: https://github.com/alexcrichton/cargo-vendor/pull/51
