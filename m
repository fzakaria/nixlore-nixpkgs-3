From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: Should we should run tests for `hspec`
Date: Mon, 06 Jul 2015 14:00:11 +0000
Message-ID: <8664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8664
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `hspec` has `doCheck = false` presumably due to infinite recursion.

The culprit is `stringbuilder` test dependency which depends on `hspec` in its own test-suite.

For `hspec` therefore, it might be worthwhile enabling tests and simply setting `dontCheck` on the `stringbuilder` used for hspec.

In my dev default.nix for hspec, I just have

```
  testDepends = [
    base directory hspec-core hspec-meta (hlib.dontCheck stringbuilder)
  ];
```

It does mean that we end up building `stringbuilder` twice (once normally and once for `hspec`) but it's a small package.

What do you think @peti ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8664
