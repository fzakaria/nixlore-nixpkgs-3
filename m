From: "Shimuuar" <Shimuuar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal2nix in release20.03 is built using GHC881 which is not in cache
Date: Thu, 07 May 2020 12:21:42 +0000
Message-ID: <87184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87184
X-GitHub-Login: Shimuuar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempt to install cabal2nix on stable channel (`release-20.03`) results in huge build which include such monster as GHC. 

**To Reproduce**
Just type: `$ nix-shell -p cabal2nix --dry-run` you'll be greeted with long list of packages.

**Expected behavior**
I would expect that it should be either downloaded from binary cache or at very least will use GHC from binary cache. Digging through commit history show that cabal2nix started using GHC881 since cfb580f6c509c282163fe7b349d44a4a561d4f50. Now it should probably use either GHC883 explicitly or just one from haskellPackages


**Notify maintainers**
@peti 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1754.b0e3df2f843 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"home-manager-20.03, nixos-20.03.1754.b0e3df2f843"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87184
