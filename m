From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audacity: disable updater and usageinfo modules
Date: Sun, 20 Dec 2026 05:46:25 +0000
Message-ID: <604947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604947
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The nixpkgs build of Audacity 3 had networking turned off, so it never checked for updates or sent usage info. That changed with Audacity 4, because upstream turns these features on by default and the package didn't turn them off.

For example, if you open Audacity 4 now, it checks for updates on startup and prompts when a new build has been released, even though it can't update itself when installed through Nix.

## Change

Turns off the updater and the usage info module using Audacity's own CMake options. This brings back the Audacity 3 behaviour for those two. Crash reporting is already off.

## Scope

This doesn't turn off all networking like in Audacity 3. Audio.com cloud saving is still enabled, because turning it off in version 4 leaves the "Save to cloud" button there, and clicking it breaks saving!

With this change, the first launch screen still mentions updates and usage info, and I noticed the privacy policy hyperlink in "About Audacity" displays as text only. Both have been reported upstream. https://github.com/audacity/audacity/issues/13148

## Verification

Built on x86_64-linux. I opened it, generated a tone, edited a sound file, exported it, saved a project and reopened it. Not built on aarch64-linux or macOS.

I used AI tools to write and review this patch.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604947
base-commit: a7184fe992754623569e1ed770642884de06253d
