From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dovecot on aarch64-darwin, clang 23.1.7 hangs compiling src/lib-json/test-json-generator.c
Date: Mon, 28 Dec 2026 01:58:43 +0000
Message-ID: <608299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608299
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228015843.IPkHKBqJ-AWXmfsD1fU0EZzKVtvILh5hMsF_nz_ddKI@z>

### Nixpkgs version

- Unstable (nixpkgs-unstable `dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0`, 2026-12-26)

### Steps to reproduce

```
nix build github:NixOS/nixpkgs/dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0#legacyPackages.aarch64-darwin.dovecot
```

on aarch64-darwin.

### Can Hydra reproduce this build failure?

Yes: https://hydra.nixos.org/build/358199816 (nixpkgs:unstable `dovecot.aarch64-darwin`, `/nix/store/gwq44qayivgl8gklq2y2ba3px5jz1yqs-dovecot-2.4.5.drv`) timed out after ~3 h.

### What happens

dovecot 2.4.5 never finishes compiling `src/lib-json/test-json-generator.c` with clang 23.1.7, the aarch64-darwin default in current unstable. The clang process stays at 100% CPU indefinitely; locally it ran for over an hour before I stopped it. In the Hydra log, `CC test-json-generator.o` starts and the other `test-json-*` programs are linked, but `CCLD test-json-generator` never appears.

The same dovecot 2.4.5 builds fine with clang 21.1.8:

- Hydra `staging-next-26.11` (clang 21.1.8 on Darwin) built it: https://hydra.nixos.org/build/358716899
- Locally, `dovecot.override { stdenv = llvmPackages_21.stdenv; }` from the unstable revision above builds successfully.

So this looks like a clang 23 regression (a compiler hang) triggered by this file, not a dovecot change. ~~Linux builds are not affected.~~

### Workaround

```nix
pkgs.dovecot.override { stdenv = pkgs.llvmPackages_21.stdenv; }
```

### System metadata

- system: `aarch64-darwin`
- host os: macOS 27.2.1
- clang: 23.1.7 (stdenv default), 21.1.8 works

### Notify maintainers

@dasJ @fpletz @helsinki-Jo @Jappie3 @Prince213

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608299
