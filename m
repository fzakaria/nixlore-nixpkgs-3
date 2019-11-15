From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: runInLinuxVM does not work on non-Linux
Date: Fri, 15 Nov 2019 20:11:18 +0000
Message-ID: <73470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73470
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`runInLinuxVM` uses a single `pkgs` set do get both “native” packages (e.g. `pkgs.qemu`) and “host” packages (e.g. `pkgs.linux`). Therefore you can only run a VM only on the same OS (and architecture?), which sounds... weird... I mean, we are running a VM, aren’t?

I kinda feel like this could be hooked to `crossSystem` somehow so that “native” packages are taken from “build” pkgs, and “host” packages are taken from “host” pkgs. I am not sure what consequences this will have, but I suppose that’s doable. Or we can, at least, pass two sets of pkgs.

I am not sure if I am missing something, but this seems to be a relatively low hanging fruit.

(Kinda somewhat tangentially related: #12039.)

### Steps to reproduce

On, e.g., macOS:
```
$ nix-build -E 'let pkgs = import <nixpkgs> {}; in pkgs.vmTools.runInLinuxVM pkgs.hello'
error: assertion failed at /nix/store/<hash>-nixpkgs-<ver>/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:56:1
```
(the failing assert is `stdenv.isLinux`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73470
