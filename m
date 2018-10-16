From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Verify doc examples
Date: Tue, 16 Oct 2018 01:55:26 +0000
Message-ID: <48497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test the function examples actually work.

Testing steps:

1. enter doc/
2. nix-shell
3. make doc-tests

It outputs something like:
```
$ make doc-tests 
cd ./functions/library; python3 ./test.py
function-library-lib.attrset.attrByPath-example-value-exists: pass
function-library-lib.attrset.attrByPath-example-default-value: pass
function-library-lib.attrsets.recursiveUpdateUntil-example: pass
function-library-lib.attrsets.recursiveUpdate-example: pass
function-library-lib.attrsets.matchAttrs-example-matching-pattern-deep: pass
5 passed, 0 failed

```
For each example without a testable program, it prints:
```
Skipping example function-library-lib.attrsets.zipAttrs-example: no <programlisting role="input">
```
If a test fails, it outputs instructions on how to test only the failing examples:
```
function-library-lib.attrsets.recursiveUpdateUntil-example: pass
function-library-lib.attrsets.recursiveUpdate-example: pass
--------  Doc test failure  --------
ID: function-library-lib.attrsets.matchAttrs-example-matching-pattern-shallow
Executing:


      {
        actual = (let lib = import /home/grahamc/projects/nixpkgs/lib; in (
          
lib.attrsets.matchAttrs
  { cpu = {}; }
  { cpu = { bits = 64; }; }

        ));
        expect = (
          
  false

        );
      }
    

Expecting:

  false

Found:
True
----
--------  Doc test failure  --------
ID: function-library-lib.attrsets.matchAttrs-example-matching-pattern-deep
Executing:


      {
        actual = (let lib = import /home/grahamc/projects/nixpkgs/lib; in (
          
lib.attrsets.matchAttrs
  { host = { cpu = {}; }; }
  { host = { cpu = { bits = 64; }; }; }

        ));
        expect = (
          false
        );
      }
    

Expecting:
false
Found:
True
----
4 passed, 2 failed
Retry failing examples with:
./functions/library/test.py --lib-dir /home/grahamc/projects/nixpkgs/lib function-library-lib.attrsets.matchAttrs-example-matching-pattern-shallow function-library-lib.attrsets.matchAttrs-example-matching-pattern-deep
```
These tests will block the Nixpkgs manual from building as well.

The XML isn't super nice to write, but I think isn't too onerous?

Anyway, rendered it looks like this:

![image](https://user-images.githubusercontent.com/76716/46988078-ee996d80-d0c4-11e8-8a69-7f0ee69c4729.png)

I also verified that python3 was already in the build closure.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48497
base-commit: 9549a22b5270a411ed53e70a20bb9f9b4748b96d
