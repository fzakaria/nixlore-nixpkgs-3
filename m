From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Allow spaces in variables set through makeWrapperArgs
Date: Sat, 16 Apr 2016 01:07:08 +0000
Message-ID: <14753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14753
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### The issue

If a user tries to set a variable containing spaces with `makeWrapperArgs`, it will be broken up on said spaces by `wrapPythonPrograms` into separate `wrapProgram` arguments, resulting in a broken wrapper script.

E.g. if you do `makeWrapperArgs = ["--set LD_PRELOAD 'lib1 lib2'"]`, the resulting wrapper line will look as such: `export LD_PRELOAD='lib1`, which obviously isn't what we want.
### The fix

Bash supports declaring an array from a string while preserving quoted elements with the following syntax: `declare -a arrName="($varWithQuotedStrings)"`. I've modified `wrapPythonPrograms` to use that rather than naively looping through `makeWrapperArgs` (which is passed from Nix as a single string and has to be broken up one way or another).

I also had to add quotes around the exported variables from `wrapProgram` to cater for this new functionality. Otherwise the above example would end up as `export LD_PRELOAD=lib1 lib2` which naturally also breaks the parser.
### The merge

This triggers a rather hefty rebuild as everything that uses `makeWrapper` is affected. The `makeWrapper` change will cause breakage if there are cases where it's already quoted, and there is a chance that the new `wrapPythonPrograms` behaviour might break some uses. It may be wise to merge the `make-wrapper.sh` fix first to reduce noise.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14753
base-commit: beb4182cc8a7072d9c331643c7e2a6d81767b654
