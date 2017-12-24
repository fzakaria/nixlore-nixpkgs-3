From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run test suite of Haskell package with `nix-build`
Date: Sun, 24 Dec 2017 12:43:22 +0000
Message-ID: <33031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33031
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a package at https://github.com/vaibhavsagar/duffer that has a slightly unusual test suite: it uses its own `.git` directory to test with. When I run the test suite with `nix-build`, it hangs at the `checkPhase`, but when I run what I think are exactly the same commands under `nix-shell` it completes in a reasonable amount of time. I should mention that this only seems to happen when I've run `git repack -ad` first as that stresses the part of the test suite that depends on the tests being run in parallel.

### Steps to reproduce

This works fine:
```bash
$ git clone https://github.com/vaibhavsagar/duffer
$ cd duffer
$ git repack -ad
$ nix-shell release.nix -A duffer
[nix-shell]$ cd duffer
[nix-shell]$ runhaskell ./Setup.hs configure --enable-tests
[nix-shell]$ runhaskell ./Setup.hs build
[nix-shell]$ runhaskell ./Setup.hs test
```

This hangs at the `checkPhase`:
```bash
$ git clone https://github.com/vaibhavsagar/duffer
$ cd duffer
$ git repack -ad
$ nix-build release.nix -A duffer
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.10.0-40-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5788_e3013543`
 - channels(vaibhavsagar): `"nixpkgs-17.09.2430.ed3b1bc8448"`
 - nixpkgs: `/home/vaibhavsagar/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33031
