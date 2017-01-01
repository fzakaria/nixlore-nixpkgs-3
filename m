From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS shell handling is broken for network users
Date: Sun, 01 Jan 2017 13:21:47 +0000
Message-ID: <21562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21562
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As NixOS provides a non-standard way of locating its user shells, `passwd` entries from non-local sources are usually broken unless they were specifically made just for NixOS. This means NixOS installations can't properly participate in a network environment with centrally managed users.  

The current workaround is to manually create links in `/bin`.  
I can imagine two possible solutions to this. The simple one is to add a module that manages symlinks in `/bin` for all active, system-wide shells. The tedious, more "pure" Nix-ish way would be to provide an additional PAM module that re-writes the shell part of a passwd entry before attempting to log in.

I would like to get opinions on this before actually attempting a fix as I've read somewhere else there was the plan to get rid of `/bin` altogether, even including `/bin/sh`. 

### Steps to reproduce

1. Set up a non-local user source such as LDAP and configure NixOS to use it
2. Create typical user entries with default shell locations such as `/bin/bash` or `/bin/zsh`
3. Attempt to log in as a network user

Expected result: User logs in and uses shell provided
Actual result: Login failure because of invalid shell 

## Technical details

* System: 16.09.1389.d7a3160 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.1389.d7a3160

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21562
