From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overrideCabal calls nest in an unexpected way
Date: Tue, 15 Sep 2015 10:48:02 +0000
Message-ID: <9871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9871
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `overrideCabal` is used to modify a derivation that was subjected to an 'overrideCabal' already, then the second (outer) invocation will use the `mkDerivaiton` function created by the first (inner) one. This means that the outer `overrideCabal` cannot undo changes made by the inner one. For example, the derivation `foo2` will have a dependency on `self.bar` in the following example:

```
foo  = overrideCabal super.foo (drv: { executableHaskellDepends = [ self.bar ] });
foo2 = overrideCabal self.foo (drv: { executableHaskellDepends = [] });
```

This seems counter-intuitive at best.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9871
