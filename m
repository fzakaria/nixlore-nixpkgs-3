From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stylish-haskell-0.9.1.1 fails (tests)
Date: Wed, 02 May 2018 18:01:23 +0000
Message-ID: <39874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39874
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
expected: "canDrink mbAge = case mbAge of\n    Just age | age > 18 -> True\n    _                   -> False\n"
 but got: "canDrink mbAge = case mbAge of\n    Just age | age > 18 -> True\n    _        -> False\n"
Language.Haskell.Stylish.Step.Tabs.Tests:
  case 01: [OK]
Language.Haskell.Stylish.Step.TrailingWhitespace.Tests:
  case 01: [OK]
Language.Haskell.Stylish.Step.UnicodeSyntax.Tests:
  case 01: [OK]

         Test Cases   Total
 Passed  62           62
 Failed  1            1
 Total   63           63
Test suite stylish-haskell-tests: FAIL
Test suite logged to:
dist/test/stylish-haskell-0.9.1.1-stylish-haskell-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
Wrapping './bin/texmfstart' and patching shebang '/bin/sh'
Wrapping './bin/texosquery' and patching shebang '/bin/sh'
builder for '/nix/store/sjasilbpmzvkkzhv5ra262xvjzxl136n-stylish-haskell-0.9.1.1.drv' failed with exit code 1

```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.33, NixOS, 18.09pre135256.6c064e6b1f3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(philipp): `""`
 - channels(root): `"nixos-18.09pre138871.af55a0c3002"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39874
