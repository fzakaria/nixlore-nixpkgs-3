From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskel: error build package insert-ordered-containers and uri-bytestring
Date: Sun, 30 Dec 2018 08:48:01 +0000
Message-ID: <53067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53067
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Error build package insert-ordered-containers

### Steps to reproduce
nixpkgs rev 6b1a429df33
nix build -f  ~/nixpkgs haskellPackages.insert-ordered-containers
```
builder for '/nix/store/c2vl0b6r6icrv2cnhzhsa9pzp2s1m7ry-insert-ordered-containers-0.2.1.0.drv' failed with exit code 1; last 10 log lines:
    die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
    confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
    configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
    defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
    defaultMain, called at Setup.hs:2:8 in main:Main
  Setup: Encountered missing dependencies:
  tasty >=0.10.1.2 && <1.2
```
nix build -f  ~/nixpkgs haskellPackages.uri-bytestring
```
builder for '/nix/store/7awm3all33j3gxn3xhlm13ykb90l1nkf-uri-bytestring-0.3.2.1.drv' failed with exit code 1; last 10 log lines:
          at test/URI/ByteString/Arbitrary.hs:(39,1)-(41,27)
      • In the second argument of ‘($)’, namely ‘SOP.hcpure p arbitrary’
        In the second argument of ‘($)’, namely
          ‘SOP.apInjs_POP $ SOP.hcpure p arbitrary’
        In the first argument of ‘oneof’, namely
          ‘(map SOP.hsequence $ SOP.apInjs_POP $ SOP.hcpure p arbitrary)’
     |
  42 | sopArbitrary' = oneof (map SOP.hsequence $ SOP.apInjs_POP $ SOP.hcpure p arbitrary)
     |                                                             ^^^^^^^^^^^^^^^^^^^^^^
  [2 of 4] Compiling URI.ByteStringQQTests ( test/URI/ByteStringQQTests.hs, dist/build/test/test-tmp/URI/ByteStringQQTests.o )
[0 built (1 failed)]
error: build of '/nix/store/7awm3all33j3gxn3xhlm13ykb90l1nkf-uri-bytestring-0.3.2.1.drv' failed

```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 19.03pre164359.60739e534d9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixos-19.03pre164359.60739e534d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53067
