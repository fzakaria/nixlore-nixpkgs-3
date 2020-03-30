From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add hunter (file manager) package
Date: Mon, 30 Mar 2020 17:25:24 +0000
Message-ID: <83554.c606133772@nixpkgs.nixlore.dev>
In-Reply-To: <83554@nixpkgs.nixlore.dev>
References: <83554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83554#issuecomment-606133772
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ stdenv
, callPackage
, makeRustPlatform
, fetchFromGitHub, IOKit ? null
}:

assert stdenv.isDarwin -> IOKit != null;

let
  # date = "2020-3-30";
  date = "2019-07-30";
  mozillaOverlay = fetchFromGitHub {
    owner = "mozilla";
    repo = "nixpkgs-mozilla";
    rev = "e912ed483e980dfb4666ae0ed17845c4220e5e7c";
    sha256 = "08fvzb8w80bkkabc1iyhzd15f4sm7ra10jn32kfch5klgl0gj3j3";
  };
  mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" {};
  rustNightly = (mozilla.rustChannelOf { inherit date; channel = "nightly"; }).rust;
  rustPlatform = makeRustPlatform {
    cargo = rustNightly;
    rustc = rustNightly;
  };
in
rustPlatform.buildRustPackage rec {
  pname = "hunter-filemanager";
  version = "1.3.5";

  src = fetchFromGitHub {
    owner = "rabite0";
    repo = "hunter";
    rev = "v${version}";
    sha256 = "0z28ymz0kr726zjsrksipy7jz7y1kmqlxigyqkh3pyh154b38cis";
  };

  RUSTC_BOOTSTRAP=1;

  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ IOKit ];

  cargoSha256 = "0qnvw4n49m9shpql8bh3l19iymkfbbsd548gm1p7k26c2n9iwc7y";

  meta = with stdenv.lib; {
    description = "The fastest file manager in the galaxy!";
    homepage = https://github.com/rabite0/hunter;
    license = licenses.wtfpl;
    maintainers = [];
    platforms = platforms.unix;
  };
}


```

fails with
```

Compiling async_value v0.2.5
   Compiling image v0.21.3
error[E0658]: use of unstable library feature 'mem_take'
   --> src/files.rs:214:38
    |
214 |                             false => std::mem::take(&mut old_buffer[old_pos])
    |                                      ^^^^^^^^^^^^^^
    |
    = note: for more information, see https://github.com/rust-lang/rust/issues/61129
    = help: add `#![feature(mem_take)]` to the crate attributes to enable

error: aborting due to previous error

For more information about this error, try `rustc --explain E0658`.
error: Could not compile `hunter`.
warning: build failed, waiting for other jobs to finish...
error: linking with `/nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc` failed: exit code: 1
  |
  = note: "/nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/bin/cc" "-Wl,--as-needed" "-Wl,-z,noexecstack" "-m64" "-L" "/nix/store/hwn3m07h6alkrw8f4pw3bkc990h4543l-rust-1.38.0-nightly-2019-07-29-04b88a9eb/lib/rustlib/x86_64-unknown-linux-gnu/lib" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/hunter_media-4fb235d29ea98d62.hunter_media.cg9z37q3-cgu.0.rcgu.o" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/deps/hunter_media-4fb235d29ea98d62" "-Wl,--gc-sections" "-pie" "-Wl,-zrelro" "-Wl,-znow" "-Wl,-O1" "-nodefaultlibs" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/deps" "-L" "/build/source/target/release/deps" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/backtrace-sys-17dc6065238b858c/out" "-L" "/build/source/target/x86_64-unknown-linux-gnu/release/build/sixel-sys-14e93ede716e855a/out/lib" "-L" "/nix/store/hwn3m07h6alkrw8f4pw3bkc990h4543l-rust-1.38.0-nightly-2019-07-29-04b88a9eb/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-Wl,-Bstatic" "/build/rustcIX3ozN/libbacktrace_sys-542bcc0a801333ad.rlib" "-Wl,--start-group" "/build/rustcIX3ozN/libbacktrace_sys-8a69cc14f6a9e6ef.rlib" "-Wl,--end-group" "/nix/store/fy4s629zgxb6gf3m65xmh3g5c48ylbxx-rust/lib/rustlib/x86_64-unknown-linux-gnu/lib/libcompiler_builtins-885d1467d513261b.rlib" "-Wl,-Bdynamic" "-lsixel" "-lgstvideo-1.0" "-lgstapp-1.0" "-lgstbase-1.0" "-lgstreamer-1.0" "-lgobject-2.0" "-lgobject-2.0" "-lglib-2.0" "-lutil" "-lutil" "-ldl" "-lrt" "-lpthread" "-lgcc_s" "-lc" "-lm" "-lrt" "-lpthread" "-lutil" "-lutil"
  = note: /nix/store/nfs9wf6ipffr9g9ylzb4i9c1i607nxvq-binutils-2.31.1/bin/ld: cannot find -lgstvideo-1.0
          /nix/store/nfs9wf6ipffr9g9ylzb4i9c1i607nxvq-binutils-2.31.1/bin/ld: cannot find -lgstapp-1.0
          /nix/store/nfs9wf6ipffr9g9ylzb4i9c1i607nxvq-binutils-2.31.1/bin/ld: cannot find -lgstbase-1.0
          /nix/store/nfs9wf6ipffr9g9ylzb4i9c1i607nxvq-binutils-2.31.1/bin/ld: cannot find -lgstreamer-1.0
          /nix/store/nfs9wf6ipffr9g9ylzb4i9c1i607nxvq-binutils-2.31.1/bin/ld: cannot find -lgobject-2.0
          /nix/store/nfs9wf6ipffr9g9ylzb4i9c1i607nxvq-binutils-2.31.1/bin/ld: cannot find -lgobject-2.0
          /nix/store/nfs9wf6ipffr9g9ylzb4i9c1i607nxvq-binutils-2.31.1/bin/ld: cannot find -lglib-2.0
          collect2: error: ld returned 1 exit status
          

error: aborting due to previous error

error: Could not compile `hunter`.
```
