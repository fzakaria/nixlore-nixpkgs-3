From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 01:12:18 +0000
Message-ID: <31150.rc153962758@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc153935344@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc153935344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r153962758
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

I mentioned the FYI only because I don't fully understand how this patch set works... yet, and wanted to make sure this wasn't overlooked.

It may already be handled.  I have a Rust project I'm packaging to run on NixOS that has two `[[bin]]` sections in the Cargo.toml.  After running my Cargo.lock through carnix, my nix package builds both binaries in the crate just fine.

The best I can figure is carnix emulates cargo's behavior here.  Carnix does parse the Cargo.toml and if it finds `[[bin]]` sections, it provides a list of bin files as `crateBin`.  Otherwise, it provides an empty list that will trigger Mic92's for loop.  There's a bit of speculation on my part in there.
