From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 17 Nov 2017 09:31:29 +0000
Message-ID: <31150.rc151638032@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r151638032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,338 @@
> [...]
> +           -L dependency=target/deps $LINK ${deps}$EXTRA_LIB --cap-lints allow \
> +           $BUILD_OUT_DIR $EXTRA_BUILD $EXTRA_FEATURES --color ${colors}
> +      fi
> +      # Remove object files to avoid "wrong ELF type"
> +      find target -type f -name "*.o" -print0 | xargs -0 rm -f
> +    '' + finalBins;
> +
> +    installCrate = crateName: ''

same for `installPhase`:

```
installCrate = crateName: ''
  runHook preInstall
  ...
  runHook postInstall
'';
```
