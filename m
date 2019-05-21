From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_testing_bcachefs fails to build
Date: Tue, 21 May 2019 01:01:41 +0000
Message-ID: <61775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61775
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recent update in PR (https://github.com/NixOS/nixpkgs/pull/61171) causes this to not build:
```
<3>stripping FHS paths in `./Documentation/cdrom/Makefile'...
<3>stripping FHS paths in `./Documentation/Makefile'...
<3>stripping FHS paths in `./Documentation/devicetree/bindings/Makefile'...
<3>stripping FHS paths in `./firmware/Makefile'...
<3>stripping FHS paths in `./ipc/Makefile'...
<3>applying patch /nix/store/cfl6rpf41mi6xf0ghhpgyj5yvvvzp70v-export-bio_iov_iter_get_pages.patch
<3>patching file block/bio.c
<3>Reversed (or previously applied) patch detected!  Assume -R? [n]
<3>Apply anyway? [n]
<3>Skipping patch.
<3>1 out of 1 hunk ignored -- saving rejects to file block/bio.c.rej
<3>builder for '/nix/store/cizjf1la4vky99xxnmpl1s2cs026rmwc-linux-config-5.0.2019.05.08.drv' failed with exit code 1
```
Looks like the patch might be now included in the upstream git repo.

CC @eadwu @davidak @chiiruno

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61775
