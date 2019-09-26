From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSSL should not take over "man passwd"
Date: Thu, 26 Sep 2019 01:09:56 +0000
Message-ID: <69443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69443
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`man passwd` should describe the password-changing utility that you get when you type `passswd` in a shell.  Instead, it describes a rarely-used sub-command of openssl.

**To Reproduce**
Steps to reproduce the behavior:
1. `man passwd`

**Expected behavior**
I see documentation about changing user passwords in /etc/shadow, like http://man7.org/linux/man-pages/man1/passwd.1.html .

**Additional context**
Here is the list of openssl subcommands that collide with actual commands (according to the command-not-found perl script):
```
ec      eplot
passwd  busybox su
ts      ts moreutils
version mailman
sha1    hashcash
base64  busybox coreutils coreutils-full libb64
```
I notice that I don't have this problem with base64 -- `man base64` brings up the coreutils manual as expected.

I am able to view the passwd manpage directly out of the store with `man /nix/store/*-shadow-*-man/share/man/man1/passwd.1.gz`

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.75, NixOS, 19.03.173547.2c61951df92 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173547.2c61951df92, nixos-hardware, nixos-unstable-20.03pre193829.f0fec244ca3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69443
