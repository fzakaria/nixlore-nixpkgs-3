From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron-cash broken
Date: Tue, 10 Mar 2020 08:14:16 +0000
Message-ID: <82221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82221
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

electron-cash is broken on nixos-unstable.

**To Reproduce**
```
$ nix-build '<nixpkgs>' -A electron-cash
...
ERROR: Could not find a version that satisfies the requirement qdarkstyle==2.6.8 (from Electron-Cash==4.0.11) (from versions: none)
ERROR: No matching distribution found for qdarkstyle==2.6.8 (from Electron-Cash==4.0.11)
builder for '/nix/store/6jpdf6jdxf4ymv7hr6wbrcgby1scxvmg-electron-cash-4.0.11.drv' failed with exit code 1
error: build of '/nix/store/6jpdf6jdxf4ymv7hr6wbrcgby1scxvmg-electron-cash-4.0.11.drv' failed
```
**Expected behavior**

Build should succeed.

**Additional context**

electron-cash requires qdarkstyle==2.6.8 but nixpkgs has version 2.8. Here is the commit message explaining why they have pinned the version number: https://github.com/Electron-Cash/Electron-Cash/commit/853060649861d2102987db5457e893840837685f

So, should we:

a. Patch electron-cash so that it doesn't pin qdarkstyle version number and hope it works now and in the future?
b. Provide also qdarkstyle 2.6.8 in nixpkgs as qdarkstyle_2_6?
c. Define qdarkstyle 2.6.8 locally inside electron-cash derivation?

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.100, NixOS, 20.03.git.a21c2fa (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: electron-cash qdarkstyle
# a list of nixos modules affected by the problem
module:
```
cc: qdarkstyle maintainer @nyanloutre and electron-cash maintainer @Lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82221
