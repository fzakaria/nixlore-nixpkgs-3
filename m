From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git pull fails with libc linking error in combinations with PKCS11 support for SSH
Date: Tue, 16 Oct 2018 15:39:31 +0000
Message-ID: <48573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48573
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Recenttly, I can not use `ssh` based endpoints anymore with `git`

It fails with:

```
[arian@t430s:~/Projects/nixos-stuff]$ git pull
dlopen /nix/store/picsldd7p8gc6rgpaxahjs5xrpz63lzg-yubico-piv-tool-1.6.1/lib/libykcs11.so failed: /nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libpthread.so.0: symbol __sigtimedwait, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
git@ssh.github.com: Permission denied (publickey).
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```





### Steps to reproduce
Use the following module in NixOS:
https://github.com/arianvp/nixos-stuff/tree/master/modules/yubikey

Try to `git pull`

`ssh` itself works fine.



## Technical details

```
[arian@t430s:~/Projects/nixos-stuff]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.821.4dd9cd3f69e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.03.133126.4df3426f5a5"`
 - channels(arian): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48573
