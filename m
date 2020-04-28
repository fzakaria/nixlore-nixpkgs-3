From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Tue, 28 Apr 2020 18:02:01 +0000
Message-ID: <86221.rc416815764@nixpkgs.nixlore.dev>
In-Reply-To: <86221.rc416774325@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.rc416774325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r416815764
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

Huh, that build error is really strange; for some reason cargo is insistent on updating probe-rs to a version that isn't what the Cargo.toml specifies, even though the versions specified aren't yanked or anything.

I think patching the lock file is reasonable for now, but bumping the versions evidently fixes things for users (us!) in practice, it'd be nice if the cargo-flash upstream could tag a new release with them.
