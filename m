From: "michas2" <michas2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stage 1 boot script does not recognize existing init
Date: Wed, 31 Oct 2018 13:05:20 +0000
Message-ID: <49519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49519
X-GitHub-Login: michas2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [stage 1 boot script](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh#L557) contains the following line: 

```
if ! test -e "$targetRoot/$stage2Init" -o ! -L "$targetRoot/$stage2Init"; then
    echo "stage 2 init script ($targetRoot/$stage2Init) not found"
    fail
fi
```

According to that everything is fine if the file exists or is *NOT* a symlink.
However in stage 1 the regular root file system is mounted under `/mnt-root/` and therefore absolute symlinks in `/mnt-root/nix/store` will not resolve. Therefore having an init living in that store will never work.

If I understand the semantic correctly the exclamation mark in the middle needs to be removed.

This kind of problem arises for example when trying to lustrate from ubuntu to nixos. In this case `switch-to-configuration` points to an init in the store which is (by the above logic) not found and the boot process comes to a sudden stop.

### Steps to reproduce

(See also #49520.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49519
