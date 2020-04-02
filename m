From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/treewide: Fix incorrectly rendered examples
Date: Thu, 02 Apr 2020 05:50:38 +0000
Message-ID: <84074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84074
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Many options define their example to be a Nix value without using
literalExample. This sometimes gets rendered incorrectly in the manual,
causing confusion like in https://github.com/NixOS/nixpkgs/issues/25516

This fixes it by using `literalExample` for such options. The list of
option to fix was determined with this expression:

```nix
let
  nixos = import ./nixos { configuration = {}; };
  lib = import ./lib;
  valid = d: {
    # escapeNixIdentifier from https://github.com/NixOS/nixpkgs/pull/82461
    set = lib.all (n: lib.strings.escapeNixIdentifier n == n) (lib.attrNames d) && lib.all (v: valid v) (lib.attrValues d);
    list = lib.all (v: valid v) d;
  }.${builtins.typeOf d} or true;

  optionList = lib.optionAttrSetToDocList nixos.options;

in map (opt: {
  file = lib.elemAt opt.declarations 0;
  loc = lib.options.showOption opt.loc;
}) (lib.filter (opt: if opt ? example then ! valid opt.example else false) optionList)
```

which when evaluated will output all options that use a Nix identifier
that would need escaping as an attribute name (this is using `escapeNixIdentifier` from #82461)

Closes https://github.com/NixOS/nixpkgs/issues/25516

Ping @davidak @ehmry 

###### Things done

- [x] Verified that evaluating above expression now yields 0 results
- [x] Checked that the docs still build successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84074
base-commit: f75c11cfdfff3448623250e151cb47df70d4f224
