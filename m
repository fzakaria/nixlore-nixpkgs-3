From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: only link build deps into build script
Date: Fri, 13 Mar 2020 10:14:00 +0000
Message-ID: <82404.rc392138144@nixpkgs.nixlore.dev>
In-Reply-To: <82404.rc392126733@nixpkgs.nixlore.dev>
References: <82404@nixpkgs.nixlore.dev> <82404.rc392126733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82404#discussion_r392138144
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -56,32 +56,67 @@ in ''
> [...]
> +  # - Make its Rust library available to rustc. This is done by
> +  #   symlinking all library dependencies into a directory that
> +  #   can be provided to rustc.
> +  # - Accumulate linking flags. These flags are largely used for
> +  #   linking native libraries.
> +  #
> +  # The crate link flags are added to the `link` and `link.final`
> +  # files.  `The link` file is used for linkage in the current

Whoops, fixed!
