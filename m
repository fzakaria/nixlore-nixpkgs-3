From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 00:06:44 +0000
Message-ID: <31150.rc153953308@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc153935344@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc153935344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r153953308
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,373 @@
> [...]
> +      echo "${crateBin}" | sed -n 1'p' | tr ',' '\n' | while read BIN; do
> +         if [ ! -z "$BIN" ]; then
> +           build_bin $BIN
> +         fi
> +      done
> +      if [[ (-z "${crateBin}") && (-e src/main.rs) ]]; then
> +         build_bin ${crateName} src/main.rs
> +      fi

FYI, cargo doesn't always build `bin/*.rs`.  https://github.com/rust-lang/cargo/issues/4013
