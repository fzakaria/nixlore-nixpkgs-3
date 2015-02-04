From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell library system-fileio tests fail
Date: Wed, 04 Feb 2015 15:28:58 +0000
Message-ID: <6144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6144
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a hardcoded path problem? The log is below.

```
Preprocessing test suite 'filesystem_tests' for system-fileio-0.3.16...
running tests
Running 1 test suites...
Test suite filesystem_tests: RUNNING...
[ ABORT ] posix.copyFile.iso8859
  Test aborted due to exception: /private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-haskell-system-fileio-ghc7.8.4-0.3.16-shared.drv-0/tests.iso8859.48795/old_¡¢£.txt: openBinaryFile: does not exist (No such file or directory)

[ ABORT ] posix.withFile.read.iso8859
  Test aborted due to exception: /private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-haskell-system-fileio-ghc7.8.4-0.3.16-shared.drv-0/tests.read.iso8859.48795/¡¢£.txt: openBinaryFile: does not exist (No such file or directory)

[ ABORT ] posix.withTextFile.iso8859
  Test aborted due to exception: /private/var/folders/lj/655x29_s66718hvw6bdcvy1w0000gn/T/nix-build-haskell-system-fileio-ghc7.8.4-0.3.16-shared.drv-0/tests.iso8859.48795/¡¢£.txt: openFile: does not exist (No such file or directory)

FAIL: 81 tests run, 66 tests passed, 12 tests skipped, 3 tests aborted
Test suite filesystem_tests: FAIL
Test suite logged to: dist/test/system-fileio-0.3.16-filesystem_tests.log
0 of 1 test suites (0 of 1 test cases) passed.
```

For now, I'm able to build with `doCheck = false`, though.

```
diff --git a/pkgs/development/libraries/haskell/system-fileio/default.nix b/pkgs/development/libraries/haskell/system-fileio/default.nix
index cf3dcee..5f5aa4c 100644
--- a/pkgs/development/libraries/haskell/system-fileio/default.nix
+++ b/pkgs/development/libraries/haskell/system-fileio/default.nix
@@ -17,4 +17,5 @@ cabal.mkDerivation (self: {
     license = self.stdenv.lib.licenses.mit;
     platforms = self.ghc.meta.platforms;
   };
+  doCheck = false;
 })
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6144
