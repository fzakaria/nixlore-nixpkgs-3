From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo from nix "Failed to resolve address for https"
Date: Thu, 05 May 2016 20:55:14 +0000
Message-ID: <15232.c217277295@nixpkgs.nixlore.dev>
In-Reply-To: <15232@nixpkgs.nixlore.dev>
References: <15232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15232#issuecomment-217277295
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `nix-shell -p rustc cargo`:

```
$ cargo build --verbose
    Updating registry `https://github.com/rust-lang/crates.io-index`
 Downloading num v0.1.32
 Downloading serde v0.7.4
 Downloading num-iter v0.1.32
 Downloading num-traits v0.1.32
 Downloading num-integer v0.1.32
   Compiling num-traits v0.1.32
     Running `rustc $HOME/.cargo/registry/src/github.com-88ac128001ac3a9a/num-traits-0.1.32/src/lib.rs --crate-name num_traits --crate-type lib -g -C metadata=a4000e09af4c8117 -C extra-filename=-a4000e09af4c8117 --out-dir $HOME/src/rust/json/json/target/debug/deps --emit=dep-info,link -L dependency=$HOME/src/rust/json/json/target/debug/deps -L dependency=$HOME/src/rust/json/json/target/debug/deps --cap-lints allow`
   Compiling serde v0.7.4
     Running `rustc $HOME/.cargo/registry/src/github.com-88ac128001ac3a9a/serde-0.7.4/src/lib.rs --crate-name serde --crate-type lib -g -C metadata=8ec2625cbecd9504 -C extra-filename=-8ec2625cbecd9504 --out-dir $HOME/src/rust/json/json/target/debug/deps --emit=dep-info,link -L dependency=$HOME/src/rust/json/json/target/debug/deps -L dependency=$HOME/src/rust/json/json/target/debug/deps --cap-lints allow`
   Compiling num-integer v0.1.32
     Running `rustc $HOME/.cargo/registry/src/github.com-88ac128001ac3a9a/num-integer-0.1.32/src/lib.rs --crate-name num_integer --crate-type lib -g -C metadata=f9f88e0f093fcdba -C extra-filename=-f9f88e0f093fcdba --out-dir $HOME/src/rust/json/json/target/debug/deps --emit=dep-info,link -L dependency=$HOME/src/rust/json/json/target/debug/deps -L dependency=$HOME/src/rust/json/json/target/debug/deps --extern num_traits=$HOME/src/rust/json/json/target/debug/deps/libnum_traits-a4000e09af4c8117.rlib --cap-lints allow`
   Compiling num-iter v0.1.32
     Running `rustc $HOME/.cargo/registry/src/github.com-88ac128001ac3a9a/num-iter-0.1.32/src/lib.rs --crate-name num_iter --crate-type lib -g -C metadata=87c7b38a4ca2f48d -C extra-filename=-87c7b38a4ca2f48d --out-dir $HOME/src/rust/json/json/target/debug/deps --emit=dep-info,link -L dependency=$HOME/src/rust/json/json/target/debug/deps -L dependency=$HOME/src/rust/json/json/target/debug/deps --extern num_traits=$HOME/src/rust/json/json/target/debug/deps/libnum_traits-a4000e09af4c8117.rlib --extern num_integer=$HOME/src/rust/json/json/target/debug/deps/libnum_integer-f9f88e0f093fcdba.rlib --cap-lints allow`
   Compiling num v0.1.32
     Running `rustc $HOME/.cargo/registry/src/github.com-88ac128001ac3a9a/num-0.1.32/src/lib.rs --crate-name num --crate-type lib -g -C metadata=789f434bcaf1d3d0 -C extra-filename=-789f434bcaf1d3d0 --out-dir $HOME/src/rust/json/json/target/debug/deps --emit=dep-info,link -L dependency=$HOME/src/rust/json/json/target/debug/deps -L dependency=$HOME/src/rust/json/json/target/debug/deps --extern num_iter=$HOME/src/rust/json/json/target/debug/deps/libnum_iter-87c7b38a4ca2f48d.rlib --extern num_traits=$HOME/src/rust/json/json/target/debug/deps/libnum_traits-a4000e09af4c8117.rlib --extern num_integer=$HOME/src/rust/json/json/target/debug/deps/libnum_integer-f9f88e0f093fcdba.rlib --cap-lints allow`
   Compiling serde_json v0.7.0 (file://$HOME/src/rust/json/json)
     Running `rustc src/lib.rs --crate-name serde_json --crate-type lib -g --out-dir $HOME/src/rust/json/json/target/debug --emit=dep-info,link -L dependency=$HOME/src/rust/json/json/target/debug -L dependency=$HOME/src/rust/json/json/target/debug/deps --extern num=$HOME/src/rust/json/json/target/debug/deps/libnum-789f434bcaf1d3d0.rlib --extern serde=$HOME/src/rust/json/json/target/debug/deps/libserde-8ec2625cbecd9504.rlib`
```

I'm running on 007ea84222f31ee96202ad96d68446ce2795e387
