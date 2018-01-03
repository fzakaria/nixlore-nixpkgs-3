From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runInLinuxVM broken on unstable
Date: Wed, 03 Jan 2018 17:03:24 +0000
Message-ID: <33378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33378
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't use runInLinuxVM?

### Steps to reproduce

```
nix build '(with import (fetchTarball channel:nixos-unstable) {}; vmTools.runInLinuxVM hello)'
builder for '/nix/store/7amq4whfdhr71skwl3310h90j1c0jmwr-hello-2.10.drv' failed with exit code 1; last 5 log lines:
  WARNING: Image format was not specified for '/dev/null' and probing guessed raw.
           Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
           Specify the 'raw' format explicitly to remove the restrictions.
  qemu-system-x86_64: -drive file=/dev/null,if=virtio,cache=unsafe,werror=report: Failed to get "consistent read" lock
  Is another process using the image?
[0 built (1 failed)]
error: build of '/nix/store/7amq4whfdhr71skwl3310h90j1c0jmwr-hello-2.10.drv' failed
```

compared to:

```
$ nix build '(with import (fetchTarball channel:nixos-17.09) {}; vmTools.runInLinuxVM hello)'
....
$ ls -l result
lrwxrwxrwx 1 will users 54 Jan  3 10:58 result -> /nix/store/0b8p7nsx45fhcd1kcnanfr8c79qzsbn3-hello-2.10
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.73, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12dtz5844_776d853`
 - channels(will): `"allvm, unstable"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33378
