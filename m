From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Mon, 20 Nov 2017 21:55:10 +0000
Message-ID: <31150.rc152122380@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r152122380
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,346 @@
> [...]
> +      export OPT_LEVEL="${toString optLevel}"
> +      export TARGET="${buildPlatform.config}"
> +      export HOST="${buildPlatform.config}"
> +      export PROFILE=${if release then "release" else "debug"}
> +      export OUT_DIR=$(pwd)/target/build/${crateName}.out
> +      export CARGO_PKG_VERSION_MAJOR=$(echo ${crateVersion} | sed -e "s/\([^\.]*\)\..*/\1/")
> +      export CARGO_PKG_VERSION_MINOR=$(echo ${crateVersion} | sed -e "s/[^\.]*\.\([^\.]*\)\..*\..*/\1/")
> +      export CARGO_PKG_VERSION_PATCH=$(echo ${crateVersion} | sed -e "s/[^\.]*\.[^\.]*\.\([^\.]*\)\..*\..*/\1/")

maybe?

```nix
nix> lib.splitString "." "10.2.3"
[ "10" "2" "3" ]
```

or in bash
```bash
[[ $crateVersion =~ ([0-9]+)\.([0-9]+)\.([0-9]+)-?(.+)? ]]
export CARGO_PKG_VERSION_MAJOR=${BASH_REMATCH[1]}
export CARGO_PKG_VERSION_MINOR=${BASH_REMATCH[2]}
export CARGO_PKG_VERSION_PATCH=${BASH_REMATCH[3]}
if [ -n "${BASH_REMATCH[4]}" ]; then
  export CARGO_PKG_VERSION_PRE=${BASH_REMATCH[4]}
fi
```
