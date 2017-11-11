From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 11 Nov 2017 22:15:48 +0000
Message-ID: <31150.rc150394863@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150394863
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,83 @@ checksum can be then take from the failed build.
> [...]
> +  hello_0_1_0 = hello_0_1_0_ {};
> +}
> +```
> +
> +In particular, note that the argument given as `--src` is copied
> +verbatim to the source.  If we look at a more complicated
> +dependencies, for instance by adding a single line `libc="*"` to our
> +`Cargo.toml`, we get the following `hello.nix`:

When I add a single dependency like you describe:
```toml
# Cargo.toml
[package]
name = "hello"
version = "0.1.0"
authors = ["Joerg Thalheim <joerg@thalheim.io>"]
[dependencies]
libc = "*"
```
```toml
# Cargo.lock
[root]
name = "hello"
version = "0.1.0"
dependencies = [
 "libc 0.2.33 (registry+https://github.com/rust-lang/crates.io-index)",
]
[[package]]
name = "libc"
version = "0.2.33"
source = "registry+https://github.com/rust-lang/crates.io-index"
[metadata]
"checksum libc 0.2.33 (registry+https://github.com/rust-lang/crates.io-index)" = "5ba3df4dcb460b9dfbd070d41c94c19209620c191b0340b929ce748a2bcd42d2"
```
`carnix` returns the following:
```console
$ carnix -o hello.nix --src ./. Cargo.lock
Prefetching libc-0.2.33
nix-prefetch-url returned:
unpacking...
path is '/nix/store/pmmp53ac3zcfwjv4vr9ap49di86j3q73-libc-0.2.33'
```
without writing anything to `hello.nix`. It works though if there are no dependencies in `Cargo.toml`:
```with import <nixpkgs> {};
let release = true;
    verbose = true;
    hello_0_1_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
      crateName = "hello";
      version = "0.1.0";
      src = ./.;
      inherit dependencies buildDependencies features release verbose;
    };
in
rec {
  hello_0_1_0 = hello_0_1_0_ {};
}
```
