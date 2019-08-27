From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/systemd.nix is broken
Date: Tue, 27 Aug 2019 09:34:53 +0000
Message-ID: <67555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67555
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The nixos systemd test currently is broken.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build nixos/tests/systemd.nix`

**Additional context**
```
error: command `dumpe2fs /dev/vdb | grep -q "^Last mount time: *n/a"' unexpectedly succeeded at /nix/store/39fb7m572abixj1qi7ddzx5lp3k64lw2-nixos-test-driver/lib/perl5/site_perl/Mach
ine.pm line 376, <__ANONIO__> line 194.                                                                                                                                               
(12.12 seconds)  
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: systemd nixosTests.systemd
# a list of nixos modules affected by the problem
module: systemd
```
cc @aszlig (88530e02b6fa9b5429dc09972b599e7b0a3af569), @Mic92, @andir, @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67555
