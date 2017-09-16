From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "value is null while a string was expected" during `nixos-rebuild`
Date: Sat, 16 Sep 2017 11:12:43 +0000
Message-ID: <29466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29466
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While trying to do a `nixos-rebuild`, I got a terribly unhelpful error.  Even with `--show-trace`, there's no reference to any file that I actually modified, or any value that I actually set to guide me in where I might have gone wrong---assuming that I am, in fact, doing something wrong, since this configuration was building fine against 56f8b3626f.

### Steps to reproduce
```
~/src/nixpkgs $ nixos-rebuild --no-build-output --show-trace dry-build
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at /home/mdorman/src/nixpkgs/nixos/modules/system/activation/top-level.nix:252:5:
while evaluating ‘foldr’ at /home/mdorman/src/nixpkgs/lib/lists.nix:34:20, called from /home/mdorman/src/nixpkgs/nixos/modules/system/activation/top-level.nix:132:12:
while evaluating ‘fold'’ at /home/mdorman/src/nixpkgs/lib/lists.nix:37:15, called from /home/mdorman/src/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘showWarnings’ at /home/mdorman/src/nixpkgs/nixos/modules/system/activation/top-level.nix:98:18, called from /home/mdorman/src/nixpkgs/nixos/modules/system/activation/top-level.nix:105:16:
while evaluating ‘foldr’ at /home/mdorman/src/nixpkgs/lib/lists.nix:34:20, called from /home/mdorman/src/nixpkgs/nixos/modules/system/activation/top-level.nix:98:23:
while evaluating ‘fold'’ at /home/mdorman/src/nixpkgs/lib/lists.nix:37:15, called from /home/mdorman/src/nixpkgs/lib/lists.nix:41:8:
while evaluating anonymous function at /home/mdorman/src/nixpkgs/nixos/modules/system/activation/top-level.nix:96:40, called from undefined position:
while evaluating the attribute ‘assertion’ at /home/mdorman/src/nixpkgs/nixos/modules/config/users-groups.nix:551:9:
while evaluating ‘idsAreUnique’ at /home/mdorman/src/nixpkgs/nixos/modules/config/users-groups.nix:367:23, called from /home/mdorman/src/nixpkgs/nixos/modules/config/users-groups.nix:377:19:
while evaluating ‘foldr’ at /home/mdorman/src/nixpkgs/lib/lists.nix:34:20, called from /home/mdorman/src/nixpkgs/nixos/modules/config/users-groups.nix:367:33:
while evaluating ‘fold'’ at /home/mdorman/src/nixpkgs/lib/lists.nix:37:15, called from /home/mdorman/src/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘filterAttrs’ at /home/mdorman/src/nixpkgs/lib/attrsets.nix:115:23, called from /home/mdorman/src/nixpkgs/nixos/modules/config/users-groups.nix:377:33:
while evaluating ‘concatMap’ at /home/mdorman/src/nixpkgs/lib/lists.nix:102:18, called from /home/mdorman/src/nixpkgs/lib/attrsets.nix:116:18:
while evaluating the attribute ‘users’ at /home/mdorman/src/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/mdorman/src/nixpkgs/lib/modules.nix:73:45, called from /home/mdorman/src/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/mdorman/src/nixpkgs/lib/modules.nix:310:9:
while evaluating the option `users.users':
while evaluating the attribute ‘mergedValue’ at /home/mdorman/src/nixpkgs/lib/modules.nix:337:5:
while evaluating anonymous function at /home/mdorman/src/nixpkgs/lib/modules.nix:337:32, called from /home/mdorman/src/nixpkgs/lib/modules.nix:337:19:
while evaluating ‘merge’ at /home/mdorman/src/nixpkgs/lib/types.nix:236:22, called from /home/mdorman/src/nixpkgs/lib/modules.nix:340:8:
while evaluating ‘merge’ at /home/mdorman/src/nixpkgs/lib/types.nix:203:20, called from /home/mdorman/src/nixpkgs/lib/types.nix:236:28:
while evaluating ‘mapAttrs’ at /home/mdorman/src/nixpkgs/lib/attrsets.nix:198:17, called from /home/mdorman/src/nixpkgs/lib/types.nix:204:9:
while evaluating ‘filterAttrs’ at /home/mdorman/src/nixpkgs/lib/attrsets.nix:115:23, called from /home/mdorman/src/nixpkgs/lib/types.nix:204:35:
while evaluating ‘concatMap’ at /home/mdorman/src/nixpkgs/lib/lists.nix:102:18, called from /home/mdorman/src/nixpkgs/lib/attrsets.nix:116:18:
while evaluating ‘zipAttrsWith’ at /home/mdorman/src/nixpkgs/lib/attrsets.nix:346:21, called from /home/mdorman/src/nixpkgs/lib/types.nix:204:66:
while evaluating ‘zipAttrsWithNames’ at /home/mdorman/src/nixpkgs/lib/attrsets.nix:331:33, called from /home/mdorman/src/nixpkgs/lib/attrsets.nix:346:27:
while evaluating ‘concatMap’ at /home/mdorman/src/nixpkgs/lib/lists.nix:102:18, called from /home/mdorman/src/nixpkgs/lib/attrsets.nix:346:46:
while evaluating anonymous function at /home/mdorman/src/nixpkgs/lib/types.nix:208:17, called from undefined position:
while evaluating ‘mapAttrsToList’ at /home/mdorman/src/nixpkgs/lib/attrsets.nix:223:23, called from /home/mdorman/src/nixpkgs/lib/types.nix:208:35:
while evaluating the attribute ‘value’ at /home/mdorman/src/nixpkgs/lib/types.nix:222:15:
value is null while a string was expected, at /home/mdorman/src/nixpkgs/lib/types.nix:222:23
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
~/src/nixpkgs $ nixos-version
18.03.git.8481e16 (Impala)
```
* Nix version: (run `nix-env --version`)
```
~/src/nixpkgs $ nix-env --version
nix-env (Nix) 1.11.14
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
~/src/nixpkgs $ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"18.03.git.8481e1652e"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
Yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29466
