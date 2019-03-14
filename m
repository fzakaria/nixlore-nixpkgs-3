From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Thu, 14 Mar 2019 23:54:49 +0000
Message-ID: <57017.c473108743@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-473108743
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this after a second try:
```
⇒  nix-build -I nixpkgs=. -A parity.cargoDeps --check
checking outputs of '/nix/store/fvqwb3q1yf8kv2h4ld8v0ij92v51g7lw-parity-2.2.9-vendor.drv'...
unpacking sources
unpacking source archive /nix/store/glsy9j0x5j23sq1rqnazs1jvd9hd7mxl-source
source root is source
patching sources
installing
    Updating git repository `https://github.com/cheme/heapsize.git`
    Updating crates.io index
    Updating git repository `https://github.com/paritytech/rust-secp256k1`
    Updating git repository `https://github.com/paritytech/app-dirs-rs`
    Updating git repository `https://github.com/paritytech/bn`
    Updating git repository `https://github.com/paritytech/jsonrpc.git`
    Updating git repository `https://github.com/paritytech/hidapi-rs`
    Updating git repository `https://github.com/paritytech/libusb-rs`
    Updating git repository `https://github.com/paritytech/trezor-sys`
    Updating git repository `https://github.com/paritytech/rust-ctrlc.git`
    Updating git repository `https://github.com/paritytech/libusb-sys`
    Updating git repository `https://github.com/tomusdrw/ws-rs`
 Downloading crates ...
  Downloaded url v1.7.1
  Downloaded indexmap v1.0.2
Traceback (most recent call last):
  File "/nix/store/7qnming9jgiqb6hk2pqfmgp4dn60vs5r-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
    main()
  File "/nix/store/7qnming9jgiqb6hk2pqfmgp4dn60vs5r-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
    assert list(data.keys()) == ["source"]
AssertionError
builder for '/nix/store/fvqwb3q1yf8kv2h4ld8v0ij92v51g7lw-parity-2.2.9-vendor.drv' failed with exit code 1
error: build of '/nix/store/fvqwb3q1yf8kv2h4ld8v0ij92v51g7lw-parity-2.2.9-vendor.drv' failed
```
dmesg:
```
[333635.128291] cargo-vendor[4457]: segfault at 0 ip 00007ffff77c430e sp 00007ffffffed820 error 4 in libc-2.27.so[7ffff7778000+13d000]
[333635.128296] Code: 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 41 57 41 56 41 55 41 54 55 53 48 89 f3 48 0f af da 48 83 ec 08 48 85 db 0f 84 22 01 00 00 <8b> 01 49 89 fc 49 89 f2 49 89 c9 25 00 80 00 00 75 59 4c 8b 81 88
```
