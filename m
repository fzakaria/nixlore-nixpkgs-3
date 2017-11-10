From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 10:15:30 +0000
Message-ID: <31150.rc150198089@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150198089
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,336 @@
> [...]
> +         EXTRA_LINK=$(sed -n "s/^cargo:rustc-link-lib=\(.*\)/\1/p" target/build/${crateName}.opt | tr '\n' ' ')
> +         EXTRA_LINK_SEARCH=$(sed -n "s/^cargo:rustc-link-search=\(.*\)/\1/p" target/build/${crateName}.opt | tr '\n' ' ')
> +         CRATENAME=$(echo ${crateName} | sed -e "s/\(.*\)-sys$/\1/" | tr '[:lower:]' '[:upper:]')
> +         grep "^cargo:" target/build/${crateName}.opt \
> +            | grep -v "^cargo:rustc-" \
> +            | grep -v "^cargo:warning=" \
> +            | grep -v "^cargo:rerun-if-changed=" \
> +            | grep -v "^cargo:rerun-if-env-changed" \

Can be expressed by one regex:

```console
$ echo 'cargo:rustc-' | grep -P "^cargo:(?!(rustc-|warning=|rerun-if-changed=|rerun-if-env-changed))"
```
