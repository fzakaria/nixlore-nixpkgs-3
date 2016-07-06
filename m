From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runInLinuxVM combined with runCommand fails
Date: Wed, 06 Jul 2016 01:19:49 +0000
Message-ID: <16742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16742
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The pattern of combining pkgs.vmTools.runInLinuxVM and pkgs.runCommand fails with the error "variable $src or $srcs should point to the source".

Bisected to pull request #15803

Looks like passAsFile is not supported when using runInLinuxVM.

A quick work around is to add "passAsFile = []" to overrides applied by runInLinuxVM.
### Steps to reproduce
```
with (import <nixpkgs> {});
with lib;

pkgs.vmTools.runInLinuxVM (pkgs.runCommand "boo" {} ''
  ${concatMapStringsSep "\n" (i: "echo baaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa") (range 1 30000)}
'')
```
fails with
```
these derivations will be built:
  /nix/store/j49h6c22v7np02jszgs9gd332nk61382-boo.drv
building path(s) ‘/nix/store/r9pp9yw5x2vr8l5l8q9kgpnb5wqb38k7-boo’
WARNING: Image format was not specified for '/dev/null' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
loading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/a2v2srhngnjlhy79smi7x383pay272ry-vm-run-stage2)
unpacking sources
variable $src or $srcs should point to the source
[    1.437850] reboot: Power down
builder for ‘/nix/store/j49h6c22v7np02jszgs9gd332nk61382-boo.drv’ failed with exit code 1
error: build of ‘/nix/store/j49h6c22v7np02jszgs9gd332nk61382-boo.drv’ failed
```
## Technical details
- System: 16.09.git.12516d7
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09.git.a69199d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16742
