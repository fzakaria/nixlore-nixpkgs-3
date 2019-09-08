From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.8.7 -> 0.9.0
Date: Sun, 08 Sep 2019 02:04:01 +0000
Message-ID: <65856.c529162144@nixpkgs.nixlore.dev>
In-Reply-To: <65856@nixpkgs.nixlore.dev>
References: <65856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65856#issuecomment-529162144
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a hash failure downloading the cargo deps:
```
hash mismatch in fixed-output derivation '/nix/store/h49svhdflx5065vi7c1lz76l8fmzrw4d-rust-cbindgen-0.9.0-vendor':
  wanted: sha256:1cn84xai1n0f8xwwwwig93dawk73g1w6n6zm4axg5zl4vrmq4j6w
  got:    sha256:1l2dmvpg7114g7kczhaxv97037wdjah174xa992hv90a79kiz8da
```
Any idea what's going on? I thought packages from `crates.io` were supposed to be reproducible...

Here's my full build log
```
<3>unpacking sources
<3>unpacking source archive /nix/store/bh97sc86a2x5yl8v66rfjk8g78bs53li-source
<3>source root is source
<3>patching sources
<3>installing
<3>    Updating registry `https://github.com/rust-lang/crates.io-index`
<3> Downloading textwrap v0.11.0
<3> Downloading syn v0.15.38
<3> Downloading rand_core v0.4.0
<3> Downloading rand v0.6.5
<3> Downloading ansi_term v0.11.0
<3> Downloading quote v0.6.12
<3> Downloading itoa v0.4.4
<3> Downloading termion v1.5.3
<3> Downloading log v0.4.6
<3> Downloading redox_syscall v0.1.54
<3> Downloading winapi-i686-pc-windows-gnu v0.4.0
<3> Downloading tempfile v3.0.8
<3> Downloading winapi-x86_64-pc-windows-gnu v0.4.0
<3> Downloading rand_hc v0.1.0
<3> Downloading vec_map v0.8.1
<3> Downloading rand_jitter v0.1.4
<3> Downloading cloudabi v0.0.3
<3> Downloading toml v0.5.1
<3> Downloading rand_xorshift v0.1.1
<3> Downloading fuchsia-cprng v0.1.1
<3> Downloading unicode-xid v0.1.0
<3> Downloading numtoa v0.1.0
<3> Downloading rand_core v0.3.1
<3> Downloading unicode-width v0.1.5
<3> Downloading rand_isaac v0.1.1
<3> Downloading autocfg v0.1.4
<3> Downloading serde v1.0.93
<3> Downloading clap v2.33.0
<3> Downloading winapi v0.3.7
<3> Downloading serde_derive v1.0.93
<3> Downloading remove_dir_all v0.5.2
<3> Downloading cfg-if v0.1.9
<3> Downloading ryu v0.2.8
<3> Downloading rand_os v0.1.3
<3> Downloading proc-macro2 v0.4.30
<3> Downloading libc v0.2.58
<3> Downloading serde_json v1.0.39
<3> Downloading rand_chacha v0.1.1
<3> Downloading rand_pcg v0.1.2
<3> Downloading atty v0.2.11
<3> Downloading strsim v0.8.0
<3> Downloading rdrand v0.4.0
<3> Downloading bitflags v1.1.0
<3> Downloading redox_termios v0.1.1
<3>   Vendoring ansi_term v0.11.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/ansi_term-0.11.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/ansi_term
<3>   Vendoring atty v0.2.11 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/atty-0.2.11) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/atty
<3>   Vendoring autocfg v0.1.4 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/autocfg-0.1.4) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/autocfg
<3>   Vendoring bitflags v1.1.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/bitflags-1.1.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/bitflags
<3>   Vendoring cfg-if v0.1.9 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/cfg-if-0.1.9) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/cfg-if
<3>   Vendoring clap v2.33.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/clap-2.33.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/clap
<3>   Vendoring cloudabi v0.0.3 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/cloudabi-0.0.3) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/cloudabi
<3>   Vendoring fuchsia-cprng v0.1.1 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/fuchsia-cprng-0.1.1) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/fuchsia-cprng
<3>   Vendoring itoa v0.4.4 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/itoa-0.4.4) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/itoa
<3>   Vendoring libc v0.2.58 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/libc-0.2.58) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/libc
<3>   Vendoring log v0.4.6 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/log-0.4.6) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/log
<3>   Vendoring numtoa v0.1.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/numtoa-0.1.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/numtoa
<3>   Vendoring proc-macro2 v0.4.30 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/proc-macro2-0.4.30) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/proc-macro2
<3>   Vendoring quote v0.6.12 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/quote-0.6.12) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/quote
<3>   Vendoring rand v0.6.5 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand-0.6.5) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand
<3>   Vendoring rand_chacha v0.1.1 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_chacha-0.1.1) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_chacha
<3>   Vendoring rand_core v0.3.1 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_core-0.3.1) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_core-0.3.1
<3>   Vendoring rand_core v0.4.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_core-0.4.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_core
<3>   Vendoring rand_hc v0.1.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_hc-0.1.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_hc
<3>   Vendoring rand_isaac v0.1.1 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_isaac-0.1.1) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_isaac
<3>   Vendoring rand_jitter v0.1.4 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_jitter-0.1.4) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_jitter
<3>   Vendoring rand_os v0.1.3 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_os-0.1.3) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_os
<3>   Vendoring rand_pcg v0.1.2 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_pcg-0.1.2) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_pcg
<3>   Vendoring rand_xorshift v0.1.1 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rand_xorshift-0.1.1) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rand_xorshift
<3>   Vendoring rdrand v0.4.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/rdrand-0.4.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/rdrand
<3>   Vendoring redox_syscall v0.1.54 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/redox_syscall-0.1.54) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/redox_syscall
<3>   Vendoring redox_termios v0.1.1 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/redox_termios-0.1.1) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/redox_termios
<3>   Vendoring remove_dir_all v0.5.2 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/remove_dir_all-0.5.2) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/remove_dir_all
<3>   Vendoring ryu v0.2.8 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/ryu-0.2.8) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/ryu
<3>   Vendoring serde v1.0.93 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/serde-1.0.93) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/serde
<3>   Vendoring serde_derive v1.0.93 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/serde_derive-1.0.93) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/serde_derive
<3>   Vendoring serde_json v1.0.39 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/serde_json-1.0.39) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/serde_json
<3>   Vendoring strsim v0.8.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/strsim-0.8.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/strsim
<3>   Vendoring syn v0.15.38 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/syn-0.15.38) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/syn
<3>   Vendoring tempfile v3.0.8 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/tempfile-3.0.8) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/tempfile
<3>   Vendoring termion v1.5.3 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/termion-1.5.3) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/termion
<3>   Vendoring textwrap v0.11.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/textwrap-0.11.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/textwrap
<3>   Vendoring toml v0.5.1 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/toml-0.5.1) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/toml
<3>   Vendoring unicode-width v0.1.5 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/unicode-width-0.1.5) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/unicode-width
<3>   Vendoring unicode-xid v0.1.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/unicode-xid-0.1.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/unicode-xid
<3>   Vendoring vec_map v0.8.1 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/vec_map-0.8.1) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/vec_map
<3>   Vendoring winapi v0.3.7 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/winapi-0.3.7) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/winapi
<3>   Vendoring winapi-i686-pc-windows-gnu v0.4.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/winapi-i686-pc-windows-gnu-0.4.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/winapi-i686-pc-windows-gnu
<3>   Vendoring winapi-x86_64-pc-windows-gnu v0.4.0 (/build/source/cargo-home.0uv/registry/src/github.com-1ecc6299db9ec823/winapi-x86_64-pc-windows-gnu-0.4.0) to /nix/store/bm16vcmnpfw6yg697r2wz1kfjc58zxlp-rust-cbindgen-0.9.0-vendor/winapi-x86_64-pc-windows-gnu
<3>To use vendored sources, add this to your .cargo/config for this project:
<3>
<3>hash mismatch in fixed-output derivation '/nix/store/h49svhdflx5065vi7c1lz76l8fmzrw4d-rust-cbindgen-0.9.0-vendor':
  wanted: sha256:1cn84xai1n0f8xwwwwig93dawk73g1w6n6zm4axg5zl4vrmq4j6w
  got:    sha256:1l2dmvpg7114g7kczhaxv97037wdjah174xa992hv90a79kiz8da
```
