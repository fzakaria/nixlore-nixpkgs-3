From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: dont clobber src /w gen code
Date: Tue, 28 Jan 2020 14:29:31 +0000
Message-ID: <78414.rc371834922@nixpkgs.nixlore.dev>
In-Reply-To: <78414.patch.503c13d66eed@nixpkgs.nixlore.dev>
References: <78414@nixpkgs.nixlore.dev> <78414.patch.503c13d66eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78414#discussion_r371834922
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -139,13 +139,8 @@ in ''
>         | sed -e "s/cargo:\([^=]*\)=\(.*\)/export DEP_$(echo $CRATENAME)_\U\1\E=\2/" > target/env
>  
>       set -e
> -     if [[ -n "$(ls target/build/${crateName}.out)" ]]; then

I don't think we have to keep the libPath version of this. This would just cause the same issue for any crate that has a custom path to the `lib.rs` file configured.
