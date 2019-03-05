From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-libre-latest is broken
Date: Tue, 05 Mar 2019 16:22:20 +0000
Message-ID: <56890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56890
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cc @alyssais

```
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/joerg/.cache/nix-review/pr-56886/build.nix
warning: substituter 'https://r-ryantm.cachix.org' does not have a valid signature for path '/nix/store/vy61kwi42ywsr3ixh76qm50d1cm9xl0p-libguestfs-appliance-1.38.0'
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
waiting for locks or build slots...
error: build of '/nix/store/v8bv3443jry202z0lyap94nzjpsv1w01-linux-5.0-libre-src.drv' on 'ssh://Mic92@prism.r' failed: builder for '/nix/store/v8bv3443jry202z0lyap94nzjpsv1w01-linux-5.0-libre-src.drv' failed with exit code 127
builder for '/nix/store/v8bv3443jry202z0lyap94nzjpsv1w01-linux-5.0-libre-src.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/17xx16fm7xhkczk8ylzjivjx4cglbi3i-linux-5.0.tar.xz
  source root is linux-5.0
  setting SOURCE_DATE_EPOCH to timestamp 1551655289 of file linux-5.0/virt/lib/irqbypass.c
  patching sources
  configuring
  no configure script, doing nothing
  building
  /nix/store/63karsgdg7fm3q0if4zfd7apbd8ac1ci-stdenv-linux/setup: line 1312: /nix/store/81hxdqyc1lz7jg7a05ndhcmbcxj3fmvl-tags-r15951/5.0-gnu/deblob-5.0: No such file or directory
  builder for '/nix/store/v8bv3443jry202z0lyap94nzjpsv1w01-linux-5.0-libre-src.drv' failed with exit code 127
cannot build derivation '/nix/store/f7nqi2xk0y1i6s27sdk5qrpq6d9fl79l-linux-config-5.0.drv': 1 dependencies couldn't be built
```

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56890
