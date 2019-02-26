From: "acyuta108" <acyuta108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave browser does not start
Date: Tue, 26 Feb 2019 21:07:27 +0000
Message-ID: <56431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56431
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Brave browser installation succeeds but cannot start:
```
$ journalctl -b | grep [b]rave
Feb 26 14:57:36 acyuta-nixos0 kernel: traps: brave[2446] trap int3 ip:555883b8e8e7 sp:7fff20e26400 error:0 in brave[55587fedc000+6962000]
```
### Steps to reproduce
```
$ nix-env -i brave
warning: there are multiple derivations named 'brave-0.59.34'; using the first one
installing 'brave-0.59.34'

$ ls -la `which brave`
lrwxrwxrwx 1 root root 67 Dec 31  1969 /home/acyuta/.nix-profile/bin/brave -> /nix/store/2sh5sjlxsivni380xhd27n9wk3bzha47-bra
$ brave
Trace/breakpoint trap
```

## Technical details
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 19.03pre169108.36f31600749 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre169108.36f31600749"`
 - channels(acyuta): `"nixos-18.09-18.09.2203.9bd45dddf81, nixpkgs-19.03pre169106.1a88aa9e0cd"`
 - nixpkgs: `/home/acyuta/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56431
