From: "tcosmo" <tcosmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't rebuild switch, type error at nixos/lib/modules.nix:255:62
Date: Sun, 02 Dec 2018 18:15:35 +0000
Message-ID: <51400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51400
X-GitHub-Login: tcosmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello, 

Since today `sudo nixos-rebuild switch` fails on my computer with the following error:

`error: value is a boolean while a set was expected, at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:255:62`

This file at this line contains:

`    // { _definedNames = map (m: { inherit (m) file; names = attrNames m.config; }) configs; };`

Would you have any idea of what is going wrong?

Thank you!

### Steps to reproduce

I changed nothing in my configuration simply did `sudo nixos-rebuild switch`.
My configuration.nix can be found here: https://pastebin.com/HH3u7FHE

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51400
