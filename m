From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.pandoc-include-code doesn't build due to failed tests
Date: Fri, 15 Jun 2018 16:37:14 +0000
Message-ID: <42073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42073
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskellPackages.pandoc-include-code` doesn't build due to failed tests. It seems as if the test fixtures are missing.

### Steps to reproduce

Running `nix-shell -p haskellPackages.pandoc-include-code` results in:
```
[...]
Preprocessing executable 'pandoc-include-code' for pandoc-include-code-1.3.0.0..
Building executable 'pandoc-include-code' for pandoc-include-code-1.3.0.0..

<no location info>: warning: [-Wmissing-home-modules]
    These modules are needed for compilation but not listed in your .cabal file's other-modules: Paths_pandoc_include_code
[1 of 2] Compiling Paths_pandoc_include_code ( dist/build/pandoc-include-code/autogen/Paths_pandoc_include_code.hs, dist/build/pandoc-include-code/pandoc-include-code-tmp/Paths_pandoc_include_code.o )
[2 of 2] Compiling Main             ( filter/Main.hs, dist/build/pandoc-include-code/pandoc-include-code-tmp/Main.o )

<no location info>: warning: [-Wmissing-home-modules]
    These modules are needed for compilation but not listed in your .cabal file's other-modules: Paths_pandoc_include_code
Linking dist/build/pandoc-include-code/pandoc-include-code ...
running tests
Running 1 test suites...
Test suite filter-tests: RUNNING...
Text.Pandoc.Filter.IncludeCode
  includes snippet:                                                   FAIL
    Exception: test/fixtures/foo-snippet.txt: openFile: does not exist (No such file or directory)
  includes snippet by exact name, not prefix:                         FAIL
    Exception: test/fixtures/foo-snippets.txt: openFile: does not exist (No such file or directory)
  disallows conflicting modes:                                        OK
  includes only lines between start and end line:                     FAIL
    Exception: test/fixtures/some-text.txt: openFile: does not exist (No such file or directory)
  dedents lines as much as specified:                                 FAIL
    Exception: test/fixtures/indents.txt: openFile: does not exist (No such file or directory)
  dedents lines as much as possible without removing non-whitespace:  FAIL
    Exception: test/fixtures/indents.txt: openFile: does not exist (No such file or directory)
  sets startFrom attribute in range mode if numberLines is present:   FAIL
    Exception: test/fixtures/some-text.txt: openFile: does not exist (No such file or directory)
  sets startFrom attribute in snippet mode if numberLines is present: FAIL
    Exception: test/fixtures/foo-snippet.txt: openFile: does not exist (No such file or directory)

7 out of 8 tests failed (0.00s)
Test suite filter-tests: FAIL
Test suite logged to: dist/test/pandoc-include-code-1.3.0.0-filter-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
builder for '/nix/store/bfv0kbhisk3ai1f2rx3rrnhygkkj5ddh-pandoc-include-code-1.3.0.0.drv' failed with exit code 1
error: build of '/nix/store/bfv0kbhisk3ai1f2rx3rrnhygkkj5ddh-pandoc-include-code-1.3.0.0.drv' failed
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09pre142817.b25a2c96146 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(chisui): `""`
 - channels(root): `"nixos-18.09pre142817.b25a2c96146"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42073
