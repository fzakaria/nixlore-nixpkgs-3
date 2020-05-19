From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure on pkgsMusl.ghc865Binary breaking all GHC versions
Date: Tue, 19 May 2020 09:39:10 +0000
Message-ID: <88160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88160
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building `ghc865Binary` on `pkgsMusl` fails with following error:

```
"/nix/store/r653jxnww0qp3biyakmj1xj5qwvg86ig-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg" --force --global-package-db "/nix/store/r653jxnww0qp3biyakmj1xj5qwvg86ig-ghc-8.6.5-binary/lib/ghc-8.6.5/package.conf.d" update rts/dist/package.conf.install
/nix/store/r653jxnww0qp3biyakmj1xj5qwvg86ig-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg: /nix/store/mncp14kchmm54a1xvlsvrp07vj3rkxr7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/r653jxnww0qp3biyakmj1xj5qwvg86ig-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg)
/nix/store/r653jxnww0qp3biyakmj1xj5qwvg86ig-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg: /nix/store/mncp14kchmm54a1xvlsvrp07vj3rkxr7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/r653jxnww0qp3biyakmj1xj5qwvg86ig-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/../terminfo-0.4.1.2/libHSterminfo-0.4.1.2-ghc8.6.5.so)
Inconsistency detected by ld.so: dl-lookup.c: 111: check_match: Assertion `version->filename == NULL || ! _dl_name_match_p (version->filename, map)' failed!
make[1]: *** [ghc.mk:991: install_packages] Error 127
make: *** [Makefile:51: install] Error 2
builder for '/nix/store/1z930k8adi569ay2i6y7f2lv1szv8yah-ghc-8.6.5-binary.drv' failed with exit code 2
```

This breaks other GHC versions too on `pkgsMusl`, since `ghc865Binary` is used when bootstrapping the others.

I did a bisect and turns out `ghc865Binary` always failed with the same error on `pkgsMusl` since it was introduced on commit https://github.com/nixos/nixpkgs/commit/3c7ef6bcd85e3e133ac6f2ab5e238934d56d902e. Previously, `ghc863Binary` used to work.

**To Reproduce**
Steps to reproduce the behavior:
1. `cd nixpkgs/`
2. `git checkout 14669dc40c4`
3. `nix-build -A pkgsMusl.haskell.packages.ghc865Binary.ghc`

cc @thefloweringash @nh2 @adamse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88160
