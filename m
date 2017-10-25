From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 5.11.1 shows black screen after login through sddm
Date: Wed, 25 Oct 2017 10:53:09 +0000
Message-ID: <30789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30789
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading to plasma 5.11.1 (#30305), plasma no longer launches after having succesfully logged in through sddm.

This issue is *separate* from sddm not launching which is related to a Qt cache issue - https://github.com/NixOS/nixpkgs/pull/30305#issuecomment-336726367.

I have 2 machines with an almost identical configuration except for hardware differences and one works fine, while the other obviously doesn't.

Works: Yoga 2 Pro with Intel graphics (modesetting driver)
Doesn't: No-brand desktop with nVidia GTX650 (nouveau driver)

sddm does launch and does show the splash screen after logon although nothing after that - just mouse pointer and black screen.

@ttuegel asked:

> Do you have any qmlcache directories in $HOME?

I did, but I have removed them all and there is no change.

**NOTE:** Refer to https://github.com/NixOS/nixpkgs/issues/30789#issuecomment-339648217 for the solution.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.9, NixOS, 18.03.git.f294d08442M (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre114421.799435b7ca"`
 - channels(peter): `""`
 - nixpkgs: `/home/peter/src/active/nixpkgs_unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30789
