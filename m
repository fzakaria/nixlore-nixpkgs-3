From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages does not properly install aeson
Date: Thu, 29 Nov 2018 12:31:59 +0000
Message-ID: <51227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51227
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to add `aeson` to a derivation where we're using shake. The shake/haskell parts look like this:

```nix
let
  shakePkgs = pkgs.haskellPackages.ghcWithPackages (ps: with ps; [base directory extra shake text unix]);
in
  # ...
```

When I add `aeson` to that list, it's downloaded but never added to the packages available to GHC. I've tried nixpkgs at:

- 03dc6471c12a0ef505ad8136ce07d47b332f2def
- 9deeaa225b5cf78cc7e17207c0cff0cb7dd7158d

and both fail in the way listed below.

### Steps to reproduce

```
nix-shell -p "haskellPackages.ghcWithPackages (ps: [ps.aeson])" --run "ghc-pkg list aeson"
```

I expected something along the lines of:

```
/nix/store/23r8bnwv1bmzs4rcbjjjqyj9694hb2kr-ghc-8.4.3-with-packages/lib/ghc-8.4.3/package.conf.d
    aeson-1.3.1.1
```

I get:

```
/nix/store/23r8bnwv1bmzs4rcbjjjqyj9694hb2kr-ghc-8.4.3-with-packages/lib/ghc-8.4.3/package.conf.d
    (no packages)
```

(but it does work for other Haskell packages, like Shake)

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - channels(brianhicks): `"nixpkgs-19.03pre155614.ac7bf94f6df"`
 - nixpkgs: `/nix/store/wrvjfvi4jv86w27nvx687r8siqhsrrs3-vr4rqp3s8fb3ifax20z0anc2n54izs64-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51227
