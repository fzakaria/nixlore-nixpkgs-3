From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.cabal-helper build failed on current master
Date: Fri, 22 Dec 2017 08:54:35 +0000
Message-ID: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Example error:

    Setup.hs:87:60: error:
        • Couldn't match expected type ‘UnitId’
                      with actual type ‘PathTemplate’
        • In the third argument of ‘substPathTemplate’, namely
            ‘(progPrefix lbi)’
          In the expression:
            substPathTemplate (packageId pd) lbi (progPrefix lbi)
          In an equation for ‘progprefix’:
              progprefix = substPathTemplate (packageId pd) lbi (progPrefix lbi)
      |
    87 |         progprefix = substPathTemplate (packageId pd) lbi (progPrefix lbi)
      |                                                            ^^^^^^^^^^^^^^

Here it is full log : [cabal-helper.log](https://github.com/NixOS/nixpkgs/files/1581975/cabal-helper.log)

### Steps to reproduce
    nix-shell -p haskellPackages.cabal-helper -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz 2> cabal-helper.log

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.71, NixOS, 18.03.git.ab623d8 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre123130.1bc288591ea"`
 - channels(wizzup): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---

`cabal-helper` seem to [support](https://gitlab.com/dxld/cabal-helper/pipelines/15274061/builds) ghc 8.2  but I can't find `cabal-helper` on [lts-10](https://www.stackage.org/lts-10.0), should it be marked as broken?

I would love to try patching but I don't know the process. If there is any example for me to study, please tell me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32969
