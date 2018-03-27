From: "TvoroG" <TvoroG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager: rp-pppoe.so: cannot open shared object file: No such file or directory
Date: Tue, 27 Mar 2018 18:01:30 +0000
Message-ID: <37926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37926
X-GitHub-Login: TvoroG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NetworkManager cannot connect over pppoe connection to the Internet.

### Steps to reproduce

`nmcli c up <connection name>`

## Technical details

Here is logs of network-manager.service:
```
Mar 27 20:55:04 tvorog NetworkManager[26609]: /nix/store/mi9rvv9a039dg5s6kw6wljr3vfkkv7mm-ppp-2.4.7/bin/pppd: /nix/store/mi9rvv9a039dg5s6kw6wljr3vfkkv7mm-ppp-2.4.7/lib/pppd/2.4.7/rp-pppoe.so: cannot open shared object file: No such file or directory
Mar 27 20:55:04 tvorog NetworkManager[26609]: /nix/store/mi9rvv9a039dg5s6kw6wljr3vfkkv7mm-ppp-2.4.7/bin/pppd: Couldn't load plugin rp-pppoe.so
Mar 27 20:55:04 tvorog NetworkManager[26609]: <warn>  [1522173304.1968] ppp-manager: pppd pid 28351 exited with error 2: pppd options error
Mar 27 20:55:04 tvorog NetworkManager[26609]: <warn>  [1522173304.1972] device (ppp0): Activation: failed for connection 'connection'
Mar 27 20:55:04 tvorog NetworkManager[26609]: <warn>  [1522173304.2021] ppp-manager: pppd pid 28352 exited with error 2: pppd options error
Mar 27 20:55:04 tvorog NetworkManager[26609]: <warn>  [1522173304.2026] device (ppp0): Activation: failed for connection 'connection`'
Mar 27 20:55:04 tvorog NetworkManager[26609]: /nix/store/mi9rvv9a039dg5s6kw6wljr3vfkkv7mm-ppp-2.4.7/bin/pppd: /nix/store/mi9rvv9a039dg5s6kw6wljr3vfkkv7mm-ppp-2.4.7/lib/pppd/2.4.7/rp-pppoe.so: cannot open shared object file: No such file or directory
Mar 27 20:55:04 tvorog NetworkManager[26609]: /nix/store/mi9rvv9a039dg5s6kw6wljr3vfkkv7mm-ppp-2.4.7/bin/pppd: Couldn't load plugin rp-pppoe.so
Mar 27 20:55:04 tvorog NetworkManager[26609]: <warn>  [1522173304.2076] ppp-manager: pppd pid 28353 exited with error 2: pppd options error
Mar 27 20:55:04 tvorog NetworkManager[26609]: <warn>  [1522173304.2080] device (ppp0): Activation: failed for connection 'connection'
```
```
$ ls /nix/store/mi9rvv9a039dg5s6kw6wljr3vfkkv7mm-ppp-2.4.7/lib/pppd/2.4.7/
minconn.so   passprompt.so  pppoatm.so   radattr.so  radrealms.so
openl2tp.so  passwordfd.so  pppol2tp.so  radius.so   winbind.so
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.30, NixOS, 18.09.git.6d8617d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(foo): `""`
 - channels(root): `""`
 - nixpkgs: `/home/foo/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37926
