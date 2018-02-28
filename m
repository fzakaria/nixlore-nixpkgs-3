From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.exa fails to compile on macOS
Date: Wed, 28 Feb 2018 19:14:11 +0000
Message-ID: <36140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36140
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install `nixpkgs.exa` on macOS 10.13 fails with

```
error: linking with `/nix/store/53h1zds6q5k4ab4l7430fbddn0l0iq1c-clang-wrapper-5.0.1/bin/cc` failed: exit code: 1
  |
  = note: "/nix/store/53h1zds6q5k4ab4l7430fbddn0l0iq1c-clang-wrapper-5.0.1/bin/cc" "-m64" "-L" "/nix/store/24rk65r8hp7l5f325vf0428qwh60rj5q-rustc-1.24.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-exa-0.8.0.drv-0/source/target/release/deps/exa-63f5e5261b4b1cf7.exa9.rcgu.o" "-o" "/private/tmp/nix-build-exa-0.8.0.drv-0/source/target/release/deps/exa-63f5e5261b4b1cf7" "-Wl,-dead_strip" "-nodefaultlibs" "-L" "/private/tmp/nix-build-exa-0.8.0.drv-0/source/target/release/deps" "-L" "/private/tmp/nix-build-exa-0.8.0.drv-0/source/target/release/build/libgit2-sys-1ef58a71f98afc5e/out/lib" "-L" "/nix/store/24rk65r8hp7l5f325vf0428qwh60rj5q-rustc-1.24.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-exa-0.8.0.drv-0/rustc.WIpOZ6nqnxD2/liblibgit2_sys-205ef4aa55063243.rlib" "/private/tmp/nix-build-exa-0.8.0.drv-0/rustc.WIpOZ6nqnxD2/libstd-42c88d32f0566f9a.rlib" "/private/tmp/nix-build-exa-0.8.0.drv-0/rustc.WIpOZ6nqnxD2/liballoc_jemalloc-c61b6e1873459f0a.rlib" "/nix/store/24rk65r8hp7l5f325vf0428qwh60rj5q-rustc-1.24.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-ba331b20e371c580.rlib" "-l" "iconv" "-framework" "Security" "-framework" "CoreFoundation" "-l" "z" "-l" "System" "-l" "resolv" "-l" "pthread" "-l" "c" "-l" "m"
  = note: ld: library not found for -liconv
          clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
```

### Steps to reproduce

1. `nix-env -i exa`

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.03pre129212.098c7f3d945"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36140
