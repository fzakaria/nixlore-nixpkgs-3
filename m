From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dart: init dartUpdateScript
Date: Sun, 13 Dec 2026 01:53:09 +0000
Message-ID: <601634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601634
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213015309.EIYNvhzNnwoZcZWnCg4RZrWPtcMJsykUxfkP8EgxA9g@z>

> [!NOTE]
> This PR is designed to be reviewed commit-by-commit

Dart and Flutter apps require generating a `pubspec.lock.json` file (and sometimes `git-hashes.json`) that reflects the content of upstream's `pubspec.lock`, but most of these apps don't refresh them when updated by nix-update/r-ryantm, thus leading to incorrect automatic updates. An increasing number of packages have ad-hoc update scripts that recompute these lockfiles, but they are generally copy-edit-pasted from one package.nix to another instead of being centralized into one script that could serve other apps.

This PR introduces a bare-bones update script named [`dartUpdateScript`](https://github.com/blokyk/nixpkgs/blob/4166d657bc22bafa552ff884be7e503fd5061bd0/pkgs/build-support/dart/build-dart-application/update-script.nix) that runs a "base updater" (`nix-update-script` by default) and then refreshes `pubspec.lock.json` and `git-hashes.json` (see [the message for `4166d657bc22b`](https://github.com/blokyk/nixpkgs/commit/4166d657bc22bafa552ff884be7e503fd5061bd0) for caveats). (It'll also creates `pubspec.lock` with `dart pub get` if upstream doesn't ship it.)

Somewhat presumptuously, it also:
1. sets that update script as the default update script of anything built with `build{Dart,Flutter}Application`, so that future updates are more correct for both existing and future packages
2. rewrites most existing packages that _had_ an ad-hoc update script to instead use this (it does leave complicated ones alone) -- it feels pretty bad to delete these scripts that others have spent hours writing and maintainers, but it's the best way to advertise that future packages should _not_ go down the rabbit hole of ad-hoc scripts (because new writers _will_ look at existing packages and think they also need to write their own script)

Please see the commit messages if you need anymore info :)

Also note that basic documentation for this update script  (docstring + 1 or 2 sentences in the manual) will be added when this PR's _code_ is stable. What I'm doing here is _proposing_ a design to get the ball rolling, but I'm more than open to changing it (notably, the fact that it removes the commit protocol supports kinda sucks).

---

Also included in this PR is [a tiny fix](https://github.com/blokyk/nixpkgs/commit/cc4ad94d3b56e09396e98a4f5e26c74e1f6fc673) to a bug I rewriting existing update scripts: if a package includes `yq-go` in their native build inputs and tries to use it outside of its build phase, it'll fail. This is because the `package-config-with-root.json` derivations added `yq` (the python one) to the `nativeBuildInputs`, which caused all of the derivation's command, including ones in the base derivation, to use `yq` instead of `yq-go`, which almost always fails. (Existing derivations worked around this by having yq-based patches be done in `preBuild` instead of somewhere in the patch phase, since `dontBuild = true` is set in the package-config derivations.)

The fix for this is to instead use `buildPackages.yq` and not touch the `nativeBuildInputs` at all. Unfortunately, this means that all Dart and Flutter packages need to be rebuilt :/ This is why this PR has so many changes, despite ostensibly only being about update scripts.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601634
base-commit: 5541074431567173b60d39d9323d39dcf26ec5b7
