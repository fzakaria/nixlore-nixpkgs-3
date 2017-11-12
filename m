From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 12 Nov 2017 10:17:24 +0000
Message-ID: <31150.rc150405841@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150405841
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,340 @@
> [...]
> +         fi
> +         rustc --crate-name $CRATE_NAME src/main.rs --crate-type bin ${rustcOpts} \
> +           ${crateFeatures} --out-dir target/bin --emit=dep-info,link \
> +           -L dependency=target/deps $LINK ${deps}$EXTRA_LIB --cap-lints allow \
> +           $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors}
> +      fi
> +      # Remove object files to avoid "wrong ELF type"
> +      rm -f $(find target -name "*.o")

should be safer:

```
find target -type f -name "*.o" -print0 | xargs -0 rm -f
```
