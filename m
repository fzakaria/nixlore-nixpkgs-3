From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell doesn't pass working directory when invoked as root
Date: Sun, 20 Jan 2019 16:47:24 +0000
Message-ID: <54376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54376
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
nix-shell somehow resets the working directory when invoked as root.
It does not do so when invoked as ordinary user.

Also this appears to break `#! nix-shell -i [...]` shebangs for me, which is why I noticed this.
When I run such a script _foo_ as root, it complains, that it can't find the file _foo_.

### Steps to reproduce

Execute nix-shell -p hello as root. Working directory will be changed to /

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.2, NixOS, 19.03pre166449.be445a9074f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166449.be445a9074f"`
 - channels(pantarhei): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54376
