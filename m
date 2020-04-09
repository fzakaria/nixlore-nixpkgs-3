From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix: Socket path too long on macOS (regression)
Date: Thu, 09 Apr 2020 11:36:43 +0000
Message-ID: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On macOS, the tests for nixpkgs.nix generate socket paths that are too long.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -i nix

**Expected behavior**

Successful build

**Screenshots**

    error: socket path '/private/var/folders/gb/5d9sp3js0x569rycy930pbkm000266/T/nix-build-nix-2.4pre7346_5e7ccdc9.drv-0/nix-test/var/nix/daemon-socket/socket' is too long

**Additional context**

This is a regression for this bug:

https://github.com/NixOS/nixpkgs/issues/27121

Reinstating the original fix - setting TMPDIR to `/tmp` - fixes the problem.

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.4.0, macOS 10.15.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(sperber): `"nixpkgs-16.03pre70724.d4bebcb"`
 - nixpkgs: `/Users/sperber/build/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.nix
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84803
