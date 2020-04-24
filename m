From: "MarceColl" <MarceColl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra fails to build due to broken darcs
Date: Fri, 24 Apr 2020 13:11:24 +0000
Message-ID: <85936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85936
X-GitHub-Login: MarceColl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am trying to deploy Hydra to my server using nixops, but the hydra derivation is failing because `darcs-2.14.2` is marked as broken.

**To Reproduce**
`$ nix-env -i hydra`

**Expected behavior**
Hydra derivation should pass

**Additional context**
```
$ nix-env -i hydra
installing 'hydra-2020-02-06'
error: Package ‘darcs-2.14.2’ in /nix/store/kp80b1nh6irma99x44ysj4ggb7djjkzd-nixpkgs-20.09pre217398.e808d11c431/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:64363 is marked as broken, refusing to evaluate.
```
**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-1079-oem, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(mcoll): `"nixpkgs-20.09pre217398.e808d11c431"`
 - nixpkgs: `/home/mcoll/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85936
