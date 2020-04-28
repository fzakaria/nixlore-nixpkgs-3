From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Tue, 28 Apr 2020 16:58:06 +0000
Message-ID: <86221.rc416774325@nixpkgs.nixlore.dev>
In-Reply-To: <86221.patch.943b7425848c@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.patch.943b7425848c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r416774325
X-GitHub-Login: emilazy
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

These dependency versions are [pinned precisely](https://github.com/probe-rs/cargo-flash/blob/4d60a470e1530ac8203f1248fbdcf4d1fd41e745/Cargo.toml#L24-L25) in the upstream `Cargo.toml`; if there's fixes from the new versions that are important to pick up, it would probably be a good idea to send a PR bumping the `Cargo.{toml,lock}` upstream.
