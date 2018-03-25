From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh: can't trap signal by name
Date: Sun, 25 Mar 2018 21:30:33 +0000
Message-ID: <37798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37798
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ trap 'echo FOO' INT
trap: undefined signal: INT
```

This is not the case on Non-NixOS systems. There it works as expected. (Tried the same version of zsh on Arch Linux.)

The basic trap functionality is not affected, if you substitute `INT` with `2` it still traps the signal.

There appears to have been something going on regards to gcc-5 in zsh upstream, but that was a few years ago:
https://github.com/zsh-users/zsh/commit/c7aa6443907ddd97b6b1e8729ce9c897de0d244c
https://github.com/zsh-users/zsh/commit/9f9a16f43c5c66d3a764ef2abaacca6a3d91f89c

As I'm too new to NixOS I don't know how edit the package to force `-include signal.h` to test if that would help or how to force a certain gcc version.

### Steps to reproduce
See description.


## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.03pre131527.ba2a04f656d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre131527.ba2a04f656d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

## Maintainer PING
(saw this in a different ticket due to the volume of issues, sorry if this is considered bad behavior.)
@chaoflow @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37798
