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
Message-ID: <20261221211834.dMFj8UIk0Z_yNXXDvTuXJO2Ak989eY9s2xNpn05AnE8@z>

The old type allowed only 0, 1, 2, 5, and the systemd-boot special strings. This was too restrictive, since the target device may in fact have a better mode available that is not reachable from any of these settings. Relax the type to any unsigned integer or one of the special strings, and coerce string values to integers for compatibility.

This would also close #332239, an older PR to do the same thing that hasn't been merged yet. The main difference between that PR and this one is that this one uses a `lib.types.coercedTo` to deal with changing the option type in a backwards compatible way. (This PR makes no attempt to forbid integer-values-as-strings in new configurations.)

This PR does cause erroneous configuration like `consoleMode = "min"` to get an unhelpful error (`toInt: Could not convert "min" to int.`) instead of something mentioning the three allowed string values. That could be avoided by using something more involved like `strMatching "0|[1-9][0-9]*"` in place of `str`. Opinions requested.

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
base-commit: 8884c22768a96a3a83be1cb5a56f33b645549a6b
