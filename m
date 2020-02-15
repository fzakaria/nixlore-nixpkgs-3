From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell generic-builder: breakage from recent Darwin changes
Date: Sat, 15 Feb 2020 17:40:33 +0000
Message-ID: <80190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80190
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The recent Haskell generic-builder changes for Darwin (in particular 8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b according to bisect) have broken `haskellPackages.lmdb-simple`.

**To Reproduce**
`nix build -f . haskellPackages.lmdb-simple` from a nixpkgs at 8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b or later on Darwin. This fails with `ld: library not found for -llmdb`.

**Additional context**
`haskellPackages.lmdb-simple` is a pure Haskell package, that depends on `haskellPackages.lmdb`, which is what actually uses the `lmdb` C dynamic library. So the problem seems to be that `haskellPackages.lmdb` fails to include the `lmdb` C library in its closure.

Interestingly, this C library has filename `liblmdb.so` not `liblmdb.dylib`, even though it looks exactly like a dylib as far as I can tell (I'm not expert in macOS linking):
```
% otool -hv /nix/store/j61mijw3m1d0dmdhgp8kas9ybzdcdq4y-lmdb-0.9.24/lib/liblmdb.so 
Mach header
      magic cputype cpusubtype  caps    filetype ncmds sizeofcmds      flags
MH_MAGIC_64  X86_64        ALL  0x00       DYLIB    13       1616   NOUNDEFS DYLDLINK TWOLEVEL NO_REEXPORTED_DYLIBS
```
So I can see why `liblmdb.so` would fail to be included into `haskellPackages.lmdb` by [the generic-builder logic](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L386-L390). However, I don't see why 8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b broke it. Nothing to do with the C or Haskell packages involved has changed for months.

Updating the generic-builder to include `.so` as well as `.dylib` files does fix the problem for me, and seems benign, so I'll submit a PR for that. But I don't feel I understand everything going on here, so I'm opening the issue in case more qualified folks can identify a better root cause fix.

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(simon): `"nixpkgs-20.03pre212770.cc1ae9f21b9"`
 - nixpkgs: `/Users/simon/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
attribute: 
 - haskellPackages.lmdb
 - haskellPackages.lmdb-simple
```

Ping @Infinisil @peti @Ericson2314 @LnL7 @shlevy from the original changes - thanks for all your efforts!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80190
