From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git tests failing on darwin
Date: Sat, 23 Nov 2019 23:22:53 +0000
Message-ID: <73997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73997
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since I'm recompiling gcc after patching it on darwin, a lot of programs are being recompiled from sources. Now I'm encountering git build fail, due to failed test.

```
t7816-grep-binary-pattern.sh ....................... Dubious, test returned 1 (wstat 256, 0x100)
Failed 4/145 subtests

...

Test Summary Report
-------------------
t7816-grep-binary-pattern.sh                     (Wstat: 256 Tests: 145 Failed: 4)
  Failed tests:  54, 57, 60, 63
  Non-zero exit status: 1
Files=876, Tests=20944, 1387 wallclock secs ( 7.12 usr  3.71 sys + 1435.49 cusr 5495.76 csys = 6942.08 CPU)
Result: FAIL
make[1]: *** [Makefile:52: prove] Error 1
make[1]: Leaving directory '/private/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-git-2.24.0.drv-0/git-2.24.0/t'
make: *** [Makefile:2750: test] Error 2
```

There's also this error, but I think it's harmless one

```
t9833-errors.sh .................................... skipped: skipping git p4 tests; no p4 or p4d
===(   20235;1317  41/?  10/?  11/?  43/?  208/?  117/?  39/?  0... )===/private/var/folders/9k/hr12t49132lgnpzq88w_h6740000gn/T/nix-build-git-2.24.0.drv-0/git-2.24.0/t/../contrib/completion/git-completion.bash: line 378: compgen: command not found
t8002-blame.sh ..................................... ok
```



**To Reproduce**
Recompile git on master branch of nixpkgs with 64bit darwin Catalina.

**Expected behavior**
Tests wont fail.

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15.1`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixpkgs-20.03pre196811.7818f30cc4b"`
 - channels(hlolli): `"darwin, nixpkgs-20.03pre201329.f1682a7f126"`
 - nixpkgs: `/Users/hlolli/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73997
