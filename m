From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/misc: Fix nixpkgs.config merge function
Date: Sat, 10 Aug 2019 18:06:52 +0000
Message-ID: <66450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66450
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously nested attrsets would override each other

With this module:
```nix
{ lib, ... }: {

  nixpkgs.config = lib.mkMerge [
    { foo.bar = true; }
    { foo.baz = true; }
  ];

}
```

Before it would evaluate to
```nix
{ foo = { baz = true; }; }
```

Now it evaluates to
```nix
{ foo = { bar = true; baz = true; }; }
```

Fixes a problem https://github.com/NixOS/nixpkgs/pull/66448 tries to workaround

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66450
base-commit: 809b38a784ea413b36d188688eb1d2318e6438da
