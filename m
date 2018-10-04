From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ldconfig misbehaviour in stackage nightly
Date: Thu, 04 Oct 2018 13:07:33 +0000
Message-ID: <47865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47865
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building a Haskell stack project with stackage `nightly-2018-10-03`, it runs into #35387.

### Steps to reproduce

Clone any Haskell project with a working `.cabal` file.
```
$ git clone git@github.com:ivanperez-keera/dunai.git
$ cd dunai/
```
Build it:
```
$ stack build --resolver nightly-2018-10-03 --haddock --test --bench --no-run-benchmarks
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 19.03pre153158.7df10f388da (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(turion): `""`
 - channels(root): `"nixos-19.03pre153158.7df10f388da"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47865
