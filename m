From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrootenv: setuid wrappers don't work
Date: Sun, 10 Dec 2017 09:44:55 +0000
Message-ID: <32536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32536
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See https://github.com/NixOS/nixpkgs/pull/31182#issuecomment-350533160 (@vcunat):

> BTW (hijacking this thread a little), the steam sandbox blocks network for me. Even the old chroot binaries that used to work won't work anymore (and this PR doesn't fix it). I suspect it's triggered by newer kernel (4.14 ATM but was broken with 4.13 as well), but I haven't confirmed that yet. When I run all the sandbox except for steam command, I get
> ```
> $ ping nixos.org
> ping: socket: Operation not permitted
> ```

### Steps to reproduce

I have the same problem on Linux 4.14. To reproduce, run:

```
$ cd nixpkgs/pkgs/build-support/build-fhs-userenv
$ nix-shell -p gnumake gcc --run 'make chrootenv'
$ ./chrootenv ping nixos.org
ping: socket: Operation not permitted
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 18.03pre121925.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"overlay, nixos-18.03pre121925.3eccd0b11d1"`
 - channels(chronos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32536
