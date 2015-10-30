From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overrideDerivation doesn't work for setting separateDebugInfo
Date: Fri, 30 Oct 2015 14:11:45 +0000
Message-ID: <10721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10721
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To enable debug info for a package that doesn't have it, one might naively expect this work:

```
  nixpkgs.config.packageOverrides = pkgs: {
    hello = overrideDerivation pkgs.hello (attrs: {
      separateDebugInfo = true;
    });
  };
```

However, this doesn't work because `separateDebugInfo` affects `mkDerivation`, not `derivation`. So we'd need some way to re-call the original `mkDerivation` invocation with new arguments.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10721
