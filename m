From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchShebangs doesn't handle /usr/bin/env -S
Date: Sun, 12 Jan 2020 00:01:53 +0000
Message-ID: <77539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77539
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
patchShebangs doesn't handle /usr/bin/env -S command args... shebangs

**To Reproduce**
Steps to reproduce the behavior:
1. Download https://github.com/mkg20001/nix/blob/master/pkgs/kseistrup-filters/default.nix
2. Remove the sed command in the install phase that drops the -S flag
3. Build it

**Expected behavior**
Should patch shebangs as it would with the sed command

(The -S flag just allows multiple arguments which are already handled)

**Additional context**
Fails with exit 1 and no output

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(maciej): `"nixpkgs-20.03pre207249.7e8454fb856"`
 - channels(root): `"nixos-20.03pre208857.e4134747f56"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77539
