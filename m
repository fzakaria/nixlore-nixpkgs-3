From: "Rovanion" <Rovanion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xarchiver fails to open a zip file due to missing binary `zipinfo`
Date: Tue, 13 Feb 2018 14:12:49 +0000
Message-ID: <34933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34933
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Having installed xarchiver by adding it to my array of systemPackages I tried to open a zip file with it. Though instead of opening the file I got the error message: 

> Failed to execute child process “zipinfo” (No such file or directory)

### Steps to reproduce

Install NixOs 17.09, add xarchiver to your system packages, download a zip through firefox and have it open in xarchiver.

I have not attempted this on any other than this machine.

## Technical details

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 17.09.2873.4c3c0e824aa (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2873.4c3c0e824aa"`
 - channels(rovanion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34933
