From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch kills the network
Date: Wed, 29 Aug 2018 10:21:03 +0000
Message-ID: <45740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45740
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Rebuilding the operating system shouldn't break the network connection ideally at all and certainly not more than 200ms. 

### Steps to reproduce
Unknown, but when only connected via wifi, there is a resource deadlock in the switching logic. I.e., something needs network, but something else has broken the wifi connection. 

Typically, canceling the operation (C-c) and then running it again works, but this is not how it should work, I think. I would like to see some guarantees listed in the manual too. I.e., "running nixos-rebuild switch when not modifying the network configuration will not break your connection", for example. 

I have seen this behavior on every laptop I have installed NixOS on. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 18.03.git.fde2012 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45740
