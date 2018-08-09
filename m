From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrk: Segmentation fault
Date: Thu, 09 Aug 2018 18:02:33 +0000
Message-ID: <44827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44827
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

wrk crashes with Segmentation fault when startet with more than 1 thread (on dual core system).

### Steps to reproduce

1. nix run nixpkgs.wrk
2. wrk -c 100 -d 30s -t 4 https://codeberg.org/
Running 30s test @ https://codeberg.org/
  4 threads and 100 connections
Segmentation fault

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132768.94d80eb7247"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44827
