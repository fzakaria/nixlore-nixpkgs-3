From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't load compiled code with GHC API using ghcWithPackages
Date: Fri, 22 Sep 2017 00:48:18 +0000
Message-ID: <29656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29656
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a small test case derived from [this](http://covariant.me/notes/ghcapi.html) at https://github.com/vaibhavsagar/experiments/tree/master/babys-first-ghc-api-call. Using `stack` or `stack --nix`, the program works as expected, but when using Nix, it fails with
```
<interactive>: fatal:
    cannot find object file 'Test.dyn_o'
    while linking an interpreted expression
```
because it seems to generate `Test.o` but be expecting to load a `Test.dyn_o`. This is also the cause of #27659. Is this the expected behaviour, and if so can I work around it in Nix or are there code changes required?

### Steps to reproduce
```bash
$ git clone https://github.com/vaibhavsagar/experiments
$ cd experiments/babys-first-ghc-api-call/
$ stack --nix build && stack --nix exec -- babys-first-ghc-api-call
"Hello world!"
$ nix-build shell.nix && result/bin/babys-first-ghc-api-call
(...)
<interactive>: fatal:
    cannot find object file 'Test.dyn_o'
    while linking an interpreted expression
```
## Technical details

* System: 17.03.1775.56da88a298 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.03.1811.8ed299faac
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29656
