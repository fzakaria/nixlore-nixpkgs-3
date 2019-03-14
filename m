From: "NickSeagull" <NickSeagull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generic-lens not building on OSX
Date: Thu, 14 Mar 2019 12:05:36 +0000
Message-ID: <57636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57636
X-GitHub-Login: NickSeagull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to build any Haskell package that relies on `generic-lens-1.1.0.0` on OSX, it will fail building with the following error:

```text
npacking sources
unpacking source archive /nix/store/4k9racj9716fznfq6a0169zkz2dy7i76-generic-lens-1.1.0.0.tar.gz
source root is generic-lens-1.1.0.0
patching sources
applying patch /nix/store/ppfialm5iifwbg6d6jpmf164qdlwpxc0-d9af1ec22785d6c21e928beb88fc3885c6f05bed.patch
patching file examples/doctest.hs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file examples/doctest.hs.rej
builder for '/nix/store/h1fr5y17ffbzd3dv0f0799zmz3scnqmc-generic-lens-1.1.0.0.drv' failed with exit code 1
error: build of '/nix/store/h1fr5y17ffbzd3dv0f0799zmz3scnqmc-generic-lens-1.1.0.0.drv' failed
```

### Steps to reproduce

Run `nix-shell -p haskellPackages.generic-lens`

## Technical details

```text
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(nick): `"nixpkgs-19.03pre167327.11cf7d6e1ff"`
 - nixpkgs: `/Users/nick/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57636
