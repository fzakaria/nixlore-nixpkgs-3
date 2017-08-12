From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.shell-conduit: tests are failing on NixOS unstable
Date: Sat, 12 Aug 2017 13:01:37 +0000
Message-ID: <28194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28194
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
haskellPackages.shell-conduit tests are failing on the unstable channel (59fa868b01c6f22b9072508cebbecdc4930034e5):

```
running tests
Running 1 test suites...
Test suite test: RUNNING...

SHELL path functions
  false
  true
ls
  home directory check FAILED [1]
  long option FAILED [2]
multiple string usage
  make two directory
list usage in variadic
  two directory
shell calls
  shell ls FAILED [3]
ordering of arguments
  echo -e
  mixed variant
  list variant
  list mixed variant - 1
  list mixed variant - 2
  list mixed variant - 3
cd
  cd /
  cd /home FAILED [4]
Piping
  basic piping
  piping of commands - example 1
  piping of commands - example 2

Failures:

  test/Spec.hs:29: 
  1) ls home directory check
       ["bin","dev","etc","nix","proc","tmp"] does not contain ["home"]

  test/Spec.hs:32: 
  2) ls long option
       [".","..","bin","dev","etc","nix","proc","tmp"] does not contain ["home"]

  test/Spec.hs:52: 
  3) shell calls shell ls
       ["bin","dev","etc","nix","proc","tmp"] does not contain ["home"]

  test/Spec.hs:103: 
  4) cd cd /home
       uncaught exception: IOException of type NoSuchThing (/home: changeWorkingDirectory: does not exist (No such file or directory))

Randomized with seed 1649258026

Finished in 0.0787 seconds
18 examples, 4 failures
Test suite test: FAIL
Test suite logged to: dist/test/shell-conduit-4.6.1-test.log
0 of 1 test suites (0 of 1 test cases) passed.

```
I tried cloning the repo, using cabal2nix and the tests pass while running inside a nix shell.

### Steps to reproduce
Run `nix-build -A haskellPackages.shell-conduit`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28194
