From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] linuxPackages.rtl88x2bu: 0-unstable-2026-12-04 -> 0-unstable-2026-12-31
Date: Sat, 02 Jan 2027 15:00:39 +0000
Message-ID: <610650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610650
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #610084 to `release-26.11`. The backport bot failed because `release-26.11` was still on 0-unstable-2026-10-27. #610337 (backport of #598467) is now merged, so `git cherry-pick -x fdac41bbb3aef36b0c041726da4c6bc772fd6790` applies without conflicts.

The upstream commit adds Linux 7.4 support (cfg80211 `key_type` argument in the key callbacks). It fixes the build of `linuxPackages_latest.rtl88x2bu` (Linux 7.4) on `release-26.11`.

AI use: this backport was prepared with Claude Code (claude-opus-5-5) and reviewed by me. Tested on x86_64-linux only.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (kernel module: `.ko` present, `modinfo` checked)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610650
base-commit: 44f6d5faa08457c5c399bbbd2237a6ad3360f4ae
