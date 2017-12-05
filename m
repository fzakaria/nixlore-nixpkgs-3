From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 05 Dec 2017 01:14:22 +0000
Message-ID: <31150.rc154823113@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc153774841@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc153774841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154823113
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,374 @@
> [...]
> +             dest=target/buildDeps
> +           fi
> +	fi
> +        ln -s -f $i/lib/*.rlib $dest #*/
> +        ln -s -f $i/lib/*.so $i/lib/*.dylib $dest #*/
> +        if [ -e "$i/lib/link" ]; then
> +            cat $i/lib/link >> target/link
> +            cat $i/lib/link >> target/link.final

I used the following to strip extra deps:

```nix
let
  stripDeps = pkg: pkgs.runCommand "${pkg.name}-deps-stripped" {}
  ''
    cp -r ${pkg} $out
    chmod -R a+w $out
    rm -rf $out/lib
    find $out/bin -name '*.d' -delete
    chmod -R a-w $out
  '';
in {
  ofborg.rs = stripDeps (pkgs.callPackage ./nix/ofborg-carnix.nix {}).ofborg_0_1_0;
}
```

and it produced:

```
$ nix-store -q --requisites result
/nix/store/dps6gpjd9vmjylqgjhdbw6kyxfbfssn7-glibc-2.26-75
/nix/store/l3a1s7ba3fgg7ydh36wcdbl78yaxnysg-openssl-1.0.2m
/nix/store/g2sg5zl2m7zm2c5fb33ppgvzaiv17a4m-rust_ofborg-0.1.0-deps-strippe

$ du -hc $(nix-store -q --requisites result)
35M	total

```
