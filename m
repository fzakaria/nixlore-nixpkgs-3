From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makeOverridable forces its original attrset rendering assert+override unusable
Date: Sun, 06 Jan 2019 09:36:07 +0000
Message-ID: <53487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53487
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# test.nix
with import <nixpkgs> {};

let
  f = { dep ? null, feature ? true }:
    assert feature1-> dep != null;
    hello;
in
  lib.makeOverridable f { }
```
```
› nix eval '(import ./test.nix).override { feature = false; }'
error: assertion failed at /private/tmp/test.nix:6:5
```
`makeOverridable` is not being lazy enough and [forces](https://github.com/NixOS/nixpkgs/blob/be1c03ddaf867e9a58499cd790d5cd72cffc6fca/lib/customisation.nix#L72) a call to the function with the original set of arguments before adding the `.override` attr. This behaviour renders `assert feature -> dep != null` (which is a common pattern in `nixpkgs`) somewhat useless: it is impossible to disable a feature whose dependency is missing with an `.override` as the original assert will trigger in any case.

I discovered this trying to install `lighttpd` (which does `assert enableWebDAV -> libuuid != null`) on darwin, but it won’t let me unset `enableWebDAV` or even override `libuuid` with some implementation.

AFAICT, @edolstra’s original `makeOverridable` made `.override` available before forcing anything, which is what I would expect, but this was changed in 9e4202d273e05c4585466385bc383581ac74d142 (@urkud) so that it can work on functions.

_P.S. To be honest, I am not sure that my analysis is correct, as this change is 8.5 (😮) years old and, apparently, no one noticed, which seems unlikely, but 🤷‍♂️. I’m not sure if there is any policy in place that says that all dep+feature asserts should evaluate to `true` by default, but if there is one, then it is probably what helps here, but then the `lighttpd` expression violates it (#40623, @rkoe, @xeji)._

(FYI @shlevy @ElvishJerricco as I saw you work on `makeOverridable`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53487
