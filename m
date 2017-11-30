From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 01:19:31 +0000
Message-ID: <31150.rc153963698@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc153935344@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc153935344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r153963698
X-GitHub-Login: grahamc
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

Oh I see, if I declared my binaries in the Cargo.toml it wouldn't require this patch? Great! Makes sense, thank you for the clarification.
