From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable starts XQuartz on startup on darwin
Date: Fri, 31 Aug 2018 20:00:50 +0000
Message-ID: <45883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45883
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since the last `nixpkgs-unstable` update, XQuartz is started when running `vim` in a terminal. This slows down vim startup a lot if XQuartz is not already started. vim should start without GUI.

### Steps to reproduce

1. Install vim on macOS via Nix
2. Start vim from a terminal

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 15.6.0, macOS 10.11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(***): `"darwin"`
 - channels(root): `"nixpkgs-18.09pre151001.1e1221c1c15"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

## Temporary workaround

One can alias `vim` to `vim -X` to avoid starting XQuartz.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45883
