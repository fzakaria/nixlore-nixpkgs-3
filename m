From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustc will not be able to discover gfortran libraries
Date: Mon, 20 Nov 2017 21:55:16 +0000
Message-ID: <31874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31874
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Compiling a Rust project which depends on `gfortran` libraries will never succeed.

### Steps to reproduce

```
$ nix-shell -p liblapack gfortran rustc cargo
$ which cc
/nix/store/bgh38jiagzdyqyf72vr6f150q7lzj3yg-gfortran-wrapper-6.4.0/bin/cc
$ cargo run --release
...
error: linking with `/nix/store/yjh21h38fmw3i4h2b5r557p4ggbvrd0v-gcc-wrapper-6.4.0/bin/cc` failed: exit code: 1
...
  = note: /nix/store/yha4q7zgm6y0ci0b57a8hbmzwyvv1w44-binutils-2.28.1/bin/ld: cannot find -lgfortran
          collect2: error: ld returned 1 exit status
```

Note how cargo/rustc still use the gcc-wrapper cc, rather than gfortran cc, which is the secret sauce for making the gfortran libraries linkable-to.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.12.14, NixOS, 18.03pre120270.2d2f5e1c4d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120787.36575de5fc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31874
