From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fbsetbg from fluxbox creates a malformed .fehbg in nixos-18.03
Date: Fri, 13 Apr 2018 00:10:16 +0000
Message-ID: <38882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38882
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using fbsetbg from fluxbox-1.3.7 and feh-2.25 on nixos-18.03 to set the desktop wallpaper creates a malformed `.fehbg` file.

### Steps to reproduce

Running:
```
fbsetbg -a -r ~/.backgrounds
```
where `~/.backgrounds` is a folder containing one or more image files (tested with jpg) results in a `~/.fehbg` file containing:
```
#!/bin/sh
'/run/current-system/sw/bin/feh' '--theme=feh' '--bg-fill' '/home/u/.backgrounds/4123.jpg' 
```
Executing this script by either `sh ~/.fehbg` or `~/.fehbg` results in:
```
.fehbg: line 3: unexpected EOF while looking for matching `''
.fehbg: line 4: syntax error: unexpected end of file
```

In the past the `.fehbg` file didn't contain quotes around each argument behaving as expected.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.git.efd3f40 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.09.1547.2231575a7d"`
 - channels(u): `"nixos-unstable-18.03pre117690.ab2cc75f78"`
 - nixpkgs: `/var/nixpkgs-channels/nixos-17.09`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38882
