From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module system throws internal error for `attrsOf` edge-case
Date: Thu, 12 Mar 2020 13:42:29 +0000
Message-ID: <82407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82407
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a `bug.nix` like
```nix
with import <nixpkgs/lib>;
evalModules {
  modules = [
    {
      options.foo = mkOption {
        type = types.attrsOf types.bool;
      };
    }
    {
      foo = 10;
    }
    {
      foo.bar = true;
    }
  ];
}
```
running `nix-instantiate bug.nix --eval -A config.foo` throws
```
error: while evaluating anonymous function at /etc/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /etc/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `foo':
while evaluating the attribute 'mergedValue' at /etc/nixpkgs/lib/modules.nix:411:5:
while evaluating anonymous function at /etc/nixpkgs/lib/modules.nix:413:22, called from /etc/nixpkgs/lib/modules.nix:413:9:
while evaluating 'merge' at /etc/nixpkgs/lib/types.nix:292:20, called from /etc/nixpkgs/lib/modules.nix:416:12:
while evaluating 'filterAttrs' at /etc/nixpkgs/lib/attrsets.nix:124:23, called from /etc/nixpkgs/lib/types.nix:293:35:
while evaluating 'zipAttrsWith' at /etc/nixpkgs/lib/attrsets.nix:356:21, called from /etc/nixpkgs/lib/types.nix:293:66:
while evaluating 'zipAttrsWithNames' at /etc/nixpkgs/lib/attrsets.nix:341:33, called from /etc/nixpkgs/lib/attrsets.nix:356:27:
while evaluating anonymous function at /etc/nixpkgs/lib/types.nix:297:17, called from undefined position:
value is an integer while a set was expected, at /etc/nixpkgs/lib/types.nix:297:22
```
Note that this is *not* a type mismatch error, but an internal module system error.

This only happens if `foo = 10` comes before `foo.bar = true;`: With the following file
```nix
with import <nixpkgs/lib>;
evalModules {
  modules = [
    {
      options.foo = mkOption {
        type = types.attrsOf types.bool;
      };
    }
    {
      foo.bar = true;
    }
    {
      foo = 10;
    }
  ];
}
```
You get the correct error:
```
error: while evaluating anonymous function at /etc/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /etc/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `foo':
while evaluating the attribute 'mergedValue' at /etc/nixpkgs/lib/modules.nix:411:5:
while evaluating anonymous function at /etc/nixpkgs/lib/modules.nix:413:22, called from /etc/nixpkgs/lib/modules.nix:413:9:
The option value `foo' in `<unknown-file>' is not of type `attribute set of booleans'.
```
Ping @nbp @rycee @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82407
