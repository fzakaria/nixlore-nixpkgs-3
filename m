From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: fixing a compilation error in some crates
Date: Fri, 16 Nov 2018 15:22:29 +0000
Message-ID: <50452.rc234242575@nixpkgs.nixlore.dev>
In-Reply-To: <50452.patch.f1de24feb89d@nixpkgs.nixlore.dev>
References: <50452@nixpkgs.nixlore.dev> <50452.patch.f1de24feb89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50452#discussion_r234242575
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -71,6 +71,8 @@ in ''
>    export CARGO_PKG_VERSION_MAJOR=${builtins.elemAt version 0}
>    export CARGO_PKG_VERSION_MINOR=${builtins.elemAt version 1}
>    export CARGO_PKG_VERSION_PATCH=${builtins.elemAt version 2}
> +  export NUM_JOBS=1

According to the docs this should not be required in the future. Does this imply that newer code will just ignore it an use the proper jobserver implementation?
