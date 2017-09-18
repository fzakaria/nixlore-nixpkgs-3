From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -p pandoc fails with circular dependency on Mac
Date: Mon, 18 Sep 2017 12:01:52 +0000
Message-ID: <29527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29527
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Build fails with:

```bash
post-installation fixup
stripping (with flags -S) in /nix/store/a9mnf1y8iyn5m6rnjgy4315gj43y4m5a-jailbreak-cabal-1.3.2-bin/bin
patching script interpreter paths in /nix/store/a9mnf1y8iyn5m6rnjgy4315gj43y4m5a-jailbreak-cabal-1.3.2-bin
stripping (with flags -S) in /nix/store/27f8zi9xniyf3hkzvqzb78f0i2zzz39h-jailbreak-cabal-1.3.2-libexec/bin
patching script interpreter paths in /nix/store/27f8zi9xniyf3hkzvqzb78f0i2zzz39h-jailbreak-cabal-1.3.2-libexec
stripping (with flags -S) in /nix/store/8bjxnl81lqqn2x6da6dzak8dm4plyh2a-jailbreak-cabal-1.3.2/lib
patching script interpreter paths in /nix/store/8bjxnl81lqqn2x6da6dzak8dm4plyh2a-jailbreak-cabal-1.3.2
patching script interpreter paths in /nix/store/r39c10ykdr978ysfrdkj5a810ffc6r8r-jailbreak-cabal-1.3.2-doc
patching script interpreter paths in /nix/store/zzr19qx7igch8ms3xrvvng5ksnpfqvh1-jailbreak-cabal-1.3.2-etc
cycle detected in the references of ‘/nix/store/8bjxnl81lqqn2x6da6dzak8dm4plyh2a-jailbreak-cabal-1.3.2’
cannot build derivation ‘/nix/store/d6car3majvbl8jc47gaalz1hd9f54x54-ChasingBottoms-1.3.1.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3yk0mcfl1wmm08jfgf7vcb9bv90hy4s3-case-insensitive-1.2.0.10.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/f62k6p12icjbphh39i1fa41vgq9623x6-lifted-base-0.2.3.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/l84ksmn5vj5pc9rg0y1av5przvyc93k9-parsec-3.1.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/17f02qry2r93091pkv4r120kwmc4kxv4-uuid-types-1.0.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hjv09s17p4bvv4fr33386x4s0ia60c1v-pandoc-1.19.2.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hjv09s17p4bvv4fr33386x4s0ia60c1v-pandoc-1.19.2.1.drv’ failed
/nix/var/nix/profiles/default/bin/nix-shell: failed to build all dependencies
```

### Steps to reproduce

```
nix-shell -p pandoc
```

## Technical details

* System: `Darwin grisu.dyndns.cern.ch 16.7.0 Darwin Kernel Version 16.7.0: Thu Jun 15 17:36:27 PDT 2017; root:xnu-3789.70.16~2/RELEASE_X86_64 x86_64`
* Nix version: `nix-env (Nix) 1.11.14`
* Nixpkgs version: 18.03pre114739.d0d905668c
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29527
