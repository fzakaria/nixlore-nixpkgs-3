From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitea: SQLite support broken
Date: Sat, 30 Mar 2019 10:23:45 +0000
Message-ID: <58576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58576
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
SQLite support was broken in Gitea by the latest change to the buildFlags.

https://github.com/NixOS/nixpkgs/blob/5bc72b87b1a82eccad03c9146a8ce86eeaa9153d/pkgs/applications/version-management/gitea/default.nix#L38

I'm currently using `buildFlags = "-tags sqlite"` to fix the issue.

### Steps to reproduce
Run Gitea with a configured Sqlite database.


## Technical details

 - system: `"x86_64-linux"`                                                               
 - host os: `Linux 4.14.103, NixOS, 18.09.2436.395a543f360 (Jellyfish)`                   
 - multi-user?: `yes`                                                                     
 - sandbox: `yes`                                                                         
 - version: `nix-env (Nix) 2.1.3`                                                         
 - channels(root): `"nixos-18.09.2436.395a543f360, nixos-unstable-19.09pre173349.07b42ccf2de"`                                                                                      
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58576
