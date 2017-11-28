From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 28 Nov 2017 11:45:13 +0000
Message-ID: <31150.c347498766@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-347498766
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier cargo build:

```
     Running `rustc --crate-name build_script_build $HOME/.cargo/registry/src/github.com-1ecc6299db9ec823/ring-0.12.1/build.rs --crate-type bin --emit=dep-info,link -C debuginfo=2 --cfg 'feature="default"' --cfg 'feature="dev_urandom_fallback"' --cfg 'feature="use_heap"' -C metadata=8ff956790586f913 -C extra-filename=-8ff956790586f913 --out-dir $HOME/hello/target/debug/build/ring-8ff956790586f913 -L dependency=$HOME/hello/target/debug/deps --extern rayon=$HOME/hello/target/debug/deps/librayon-489c6b03b7429044.rlib --extern gcc=$HOME/hello/target/debug/deps/libgcc-2032d756d7fe8ecd.rlib --cap-lints allow`
```

buildRustCrate:

```
Running rustc --crate-name build_script_build build.rs --crate-type bin -C opt-level=3 --cfg feature="dev_urandom_fallback" --cfg feature="use_heap" --out-dir target/build/ring --emit=dep-info,link -L dependency=target/buildDeps --extern gcc=/nix/store/g5hbg72fsj5dcw247vymyf7pzcng5qbi-rust_gcc-0.3.54/lib/libgcc-daaba83e95.rlib --extern rayon=/nix/store/zgw2r8w97i0wknmv93n6g3all7j1dw0m-rust_rayon-0.8.2/lib/librayon-2646a6954c.rlib --cap-lints allow --color always
```

Will try to look into it more later.
