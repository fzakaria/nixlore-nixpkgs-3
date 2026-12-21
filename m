From: "howtonotwin" <howtonotwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: Allow any nonnegative integer in consoleMode
Date: Mon, 21 Dec 2026 21:18:34 +0000
Message-ID: <605718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605718
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221211834.fQPuycDvNXiSwqWYPrPqTgY865AggsMXuhE1EtXbT4E@z>

The old type allowed only 0, 1, 2, 5, and the systemd-boot special strings. This was too restrictive, since the target device may in fact have a better mode available that is not reachable from any of these settings. Relax the type to any unsigned integer or one of the special strings, and coerce string values to integers for compatibility. (`loader.conf(5)` says that `console-mode` takes "a number"; systemd-boot's actual code parses to a `uint64_t`.)

This would also close #332239, an older PR to do the same thing that hasn't been merged yet. The main difference between that PR and this one is that this one uses a `lib.types.coercedTo` to deal with changing the option type in a backwards compatible way. (This PR makes no attempt to forbid integer-values-as-strings in new configurations.)

Note that the use of `strMatching "[0-9]*"` in place of `str` is necessary in order to get correct error messages for erroneous configurations like `consoleMode = "foo"`. With just `str`, the error would come from evaluating `toInt "foo"` and would not mention the three allowed string values. (The way this PR is written, the use of `strMatching` is also required to get correct values like `"auto"` to the `enum` where they can be accepted.) The regex is not precise, e.g. `consoleMode = "077"` still causes an error from `toInt` instead of from the module system. I think that's a good thing, since in that case (IMO) the error `toInt` gives about an octal-looking notation is better than the module type system error.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`: My NixOS configuration builds, installs the bootloader, and boots with `consoleMode = 4`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605718
base-commit: 8cba1c4d15a780a82fe2af103cc22383794ab05a
