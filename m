From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/tests: Allow overriding pkgs independent of lib being tested
Date: Sat, 25 Apr 2020 21:43:05 +0000
Message-ID: <86024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86024
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently, the lib tests depend on the pkgs in the same nixpkgs tree to run the tests, for trivial things like `pkgs.runCommand` and such. This means when there's mass rebuilds due to a changed stdenv, the lib tests can't be run! Currently @GrahamcOfBorg fails to run the lib tests for stdenv rebuilds because of that, an example: https://github.com/NixOS/nixpkgs/pull/85951.

With this PR, you can now override only the `pkgs` used for the lib tests, e.g.
```
nix-build lib/tests/release.nix --arg pkgs 'import <nixpkgs> {}'
```
would allow you to still run tests even with stdenv rebuilds, assuming you have a somewhat working `<nixpkgs>`. This can then be used by ofborg to always run lib tests (see https://github.com/NixOS/ofborg/pull/472 which implements this)

###### Things done

- [x] Verified that changing stdenv still allows you to run the tests quickly with `--arg pkgs 'import <nixpkgs> {}'`
- [x] Added check that prevents `pkgs.lib` from being used, instead the lib in the nixpkgs tree should be used instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86024
base-commit: d13a19cfbaf43b1ad2fcf835b1a05410c2f98bcb
