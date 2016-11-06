From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hakyll fails to build on NixOS 16.09
Date: Sun, 06 Nov 2016 13:00:08 +0000
Message-ID: <20217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20217
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While running the test suite the Hakyll version 4.9.0.0 build in NixOS 16.09 emits the following (my abbreviation):
```
Test suite hakyll-tests: RUNNING...
Hakyll
  Hakyll.Core.Dependencies.Tests
    [ 1] analyze:          OK (0.01s)
    [ 2] analyze:          OK
…
  Hakyll.Core.Runtime.Tests
    [ 1] run:                [ERROR] Hakyll.Core.Compiler.Require.load: partial.html (snapshot _final) was not found in the cache, the cache might be corrupted or the item you are referring to might not exist
FAIL
      Exception: tests/data/partial.html.out: openFile: does not exist (No such file or directory)
…
  Hakyll.Core.Template.Tests
    case01:                OK
    case02:                FAIL
      Exception: tests/data/strip.html.out: openFile: does not exist (No such file or directory)
    applyJoinTemplateList: OK
    [ 1] readTemplate:     OK
…

2 out of 125 tests failed (0.49s)
Test suite hakyll-tests: FAIL
```
The issue seems to have been resolved in Hakyll version 4.9.1.0 since it includes the pull request https://github.com/jaspervdj/hakyll/pull/480.

### Steps to reproduce

In 16.09 run, e.g., `nix-build '<nixpkgs>' -A haskellPackages.hakyll`.

## Technical details

* System: 16.09.931.33c38c4 (Flounder)
* Nix version: nix-env (Nix) 1.11.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20217
