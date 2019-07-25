From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: change merge strategy for `str`, `int`, `float`, `path` and `enum`
Date: Thu, 25 Jul 2019 15:29:25 +0000
Message-ID: <65380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65380
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change to `mergeEqualOption`, to improve mergeability of modules.

Without this, we have a conflict:
```
$ nix-instantiate nixos --arg configuration '{ lib, config, ...}: { 
    boot.isContainer = true;
    imports = [ 
       { services.postgresql.enable = true; } 
       { users.users.postgres.uid = config.ids.uids.postgres; }  
    ]; }' -A system
error: The unique option `users.users.postgres.uid' is defined multiple times, in:
 - /home/danbst/dev/nixpkgs/nixos/modules/services/databases/postgresql.nix
 - <unknown-file>.
```
Usually, it is enough to `mkOverride 1001` or `mkDefault` to overcome this limitation, but I wonder why was that restrictive merge strategy used.

cc @nbp @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65380
base-commit: 173a5408d2ac452751035f8da89098d9cd042dd0
