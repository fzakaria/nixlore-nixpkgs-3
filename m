From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Thu, 07 Mar 2019 15:07:28 +0000
Message-ID: <57017.c470562256@nixpkgs.nixlore.dev>
In-Reply-To: <57017@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#issuecomment-470562256
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am only seeing
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/glsy9j0x5j23sq1rqnazs1jvd9hd7mxl-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "installPhase" }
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
  Downloaded digest v0.7.6
  Downloaded crossbeam-deque v0.5.2
Traceback (most recent call last):
  File "/nix/store/7qnming9jgiqb6hk2pqfmgp4dn60vs5r-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
    main()
  File "/nix/store/7qnming9jgiqb6hk2pqfmgp4dn60vs5r-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
    assert list(data.keys()) == ["source"]
AssertionError
```
When running `nix-build -I nixpkgs=. -A parity.cargoDeps --check` on this PR.
Is that what you are seeing?

*EDIT*: Now I see the segfault in dmesg: `cargo-vendor[31122]: segfault at 576d ip 00007ffff7f93ac5 sp 00007ffffffee100 error 4 in libcurl.so.4.5.0[7ffff7f4e000+61000]`
