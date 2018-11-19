From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: fixing a compilation error in some crates
Date: Mon, 19 Nov 2018 18:23:03 +0000
Message-ID: <50452.rc234729290@nixpkgs.nixlore.dev>
In-Reply-To: <50452.rc234242118@nixpkgs.nixlore.dev>
References: <50452@nixpkgs.nixlore.dev> <50452.rc234242118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50452#discussion_r234729290
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -71,6 +71,8 @@ in ''
>    export CARGO_PKG_VERSION_MAJOR=${builtins.elemAt version 0}
>    export CARGO_PKG_VERSION_MINOR=${builtins.elemAt version 1}
>    export CARGO_PKG_VERSION_PATCH=${builtins.elemAt version 2}
> +  export NUM_JOBS=1
> +  export RUSTC="rustc"

I remember `rustc` to do a realpath on /proc/self/exe at some point, when trying to cheat with our rustup patch.
