From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: node-gyp requires python(2) to be installed
Date: Tue, 21 Jan 2020 19:26:48 +0000
Message-ID: <78205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78205
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
1. Run these commands:
```
nix-shell -p nodejs nodePackages.node-gyp --pure
mkdir tmp
cd tmp
npm init -y
npm i piface
```
Last command will fail with an error saying `python executable not found`. It will fail even if you have `python3` installed.

**Expected behavior**
`node-gyp` package should be linked to `python2`.

**Metadata**
 - system: `0`
 - host os: `Linux 4.19.80, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(saga): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78205
