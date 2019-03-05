From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multibootusb can not find the Qt platform plugin "xcb"
Date: Tue, 05 Mar 2019 22:49:18 +0000
Message-ID: <56921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56921
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `multibootusb` with `nix-shell` gives an error:

```
$ sudo nix-shell -p multibootusb --run multibootusb
[sudo] password for romildo: 
Using python version  3.6.8 (default, Dec 24 2018, 03:01:30) 
[GCC 7.4.0] on platform Linux-4.20.13-x86_64-with-glibc2.3.4
Running multibootusb version 9.2.0 from source...
Starting multibootusb GUI...
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

/nix/store/sy574divnvrb6z5gdn8jl89rlvqwcav1-multibootusb-9.2.0/bin/multibootusb: line 6: 11396 Aborted                 "/nix/store/lwwk80ls3sb1dfljfsrrx6wlkjkd8imn-python3-3.6.8/bin/python" "multibootusb"
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.13, NixOS, 19.09pre171786.34aa254f9eb (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre171786.34aa254f9eb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56921
