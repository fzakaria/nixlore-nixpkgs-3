From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Group management is broken
Date: Thu, 20 Sep 2018 11:57:09 +0000
Message-ID: <46966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46966
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I just ran the `groups` command it only returned a single group. 
I use the declarative method of specifying users and group membership. 
I did not modify my configuration.nix, but I did have an incomplete run of a switch operation. As such the configuration management is not atomic, which I believe is bug. 

In formal terms: 
There exists a time `t` and configurations `c,c'` such that when `nixos-rebuild switch` is interrupted at time `t` for a new configuration `c` that does not modify group configuration where `c' != c'`, that after the interruption and after the `nixos-rebuild switch` has ended the group membership relation on `c` and `c'` is different. 

I believe the desired result is that the group membership relation is *not* modified under such conditions. Under some circumstances, this could also possibly imply a security problem, although I have only witnessed being locked out of certain groups. 

### Steps to reproduce
I suspect that if you run it a million times and purposefully try to reproduce it, you can, but I'd recommend looking at the source code and instead trying to show that it should work in all cases (in which case you will fail). 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.03.git.8edf566 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46966
