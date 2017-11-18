From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 18 Nov 2017 10:03:12 +0000
Message-ID: <31150.rc151834308@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r151834308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,338 @@
> [...]
> +           EXTRA_BUILD_FLAGS=$(cat target/link_)
> +         fi
> +         if [ -e target/link.build ]; then
> +           EXTRA_BUILD_FLAGS="$EXTRA_BUILD_FLAGS $(cat target/link.build)"
> +         fi
> +         if ${toString verbose}; then
> +           echo $boldgreen""Running$norm rustc --crate-name build_script_build $BUILD --crate-type bin ${rustcOpts} ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link -L dependency=target/buildDeps ${buildDeps} --cap-lints allow $EXTRA_BUILD_FLAGS
> +         fi

```nix
${optionalString verbose ''
   echo $boldgreen""Running$norm rustc --crate-name build_script_build $BUILD --crate-type bin ${rustcOpts} ${crateFeatures} --out-dir target/build/${crateName} --emit=dep-info,link -L dependency=target/buildDeps ${buildDeps} --cap-lints allow $EXTRA_BUILD_FLAGS
''}
```
