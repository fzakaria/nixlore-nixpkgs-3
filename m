From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Sun, 03 May 2020 22:35:38 +0000
Message-ID: <86221.rc419169701@nixpkgs.nixlore.dev>
In-Reply-To: <86221.rc416774325@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.rc416774325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r419169701
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-flash/cargo-lock.patch b/pkgs/development/tools/rust/cargo-flash/cargo-lock.patch
> @@ -0,0 +1,35 @@
> [...]
> + name = "probe-rs"
> +-version = "0.6.0"
> ++version = "0.6.2"
> ++source = "registry+https://github.com/rust-lang/crates.io-index"
> ++checksum = "9b4508248f016eb7f7a50751b9c3e8f9e25add169feac006aef5115dbb5e42be"
> + dependencies = [
> +  "base64",
> +  "bitfield",

>  cargo is insistent on updating probe-rs to a version that isn't what the Cargo.toml specifies

A few days ago I heard about this behavior to be intentional, cargo updates dependencies sometimes even if passed the `--frozen` argument and a `Cargo.lock`. The [docs](https://doc.rust-lang.org/cargo/commands/cargo-install.html) for `--frozen` state this (which implicitly explains the observation):

> Either of these flags requires that the Cargo.lock file is up-to-date. If the lock file is missing, or it needs to be updated, Cargo will exit with an error.
