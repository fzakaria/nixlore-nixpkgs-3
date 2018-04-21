From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-shell -p gcc` no longer works if `argv[0]` is not equal to `nix-shell`
Date: Sat, 21 Apr 2018 16:46:55 +0000
Message-ID: <39307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39307
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have an alias to nix-shell called `ns`. This alias is passing the argv[0] of the actual alias to the command, which used to work before but doesn’t any longer with the following error
```
$ strace -e trace=execve ns -p gcc 
execve("/run/current-system/sw/bin/ns", ["ns", "-p", "gcc"], 0x7fff7471c4c0 /* 40 vars */) = 0
execve("/nix/store/ymnw2mphwf1bc33v2vvh7z4vswmhj7lw-nix-2.0/bin/nix-shell", ["ns", "--run", "fish", "-p", "gcc"], 0x7ffe6a0b88b8 /* 40 vars */) = 0
these derivations will be built:
  /nix/store/2ppfqblnfjnswz4gm9qd7mr1qx9i7qg5-shell.drv
building '/nix/store/2ppfqblnfjnswz4gm9qd7mr1qx9i7qg5-shell.drv'...
builder for '/nix/store/2ppfqblnfjnswz4gm9qd7mr1qx9i7qg5-shell.drv' failed to produce output path '/nix/store/m6810cjvq5mkaqr681h345hf07fwa4hf-shell'
error: build of '/nix/store/2ppfqblnfjnswz4gm9qd7mr1qx9i7qg5-shell.drv' failed
+++ exited with 1 +++
```
Making sure that `argv[0] = "nix-shell"` is passed makes the build work again. This is a regression from, I believe, nix 2.0 upgrade.

### Steps to reproduce

Compile the following program with `cc -o /tmp/test` and run `/tmp/test`:
```c
#include<stdlib.h>
#include<unistd.h>
static char *ARGS[1024] = { NULL };
int main(int argc, char **argv) {
    ARGS[0] = argv[0];
    ARGS[1] = "-p";
    ARGS[2] = "gcc";
    ARGS[3] = "--run";
    ARGS[4] = "gcc --version";
    return execv("/run/current-system/sw/bin/nix-shell", ARGS);
}
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.17, NixOS, 18.09pre137207.92f0d31b949 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - channels(nagisa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39307
