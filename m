From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] [26.05] gnome: 50.6 -> 50.7
Date: Sat, 19 Dec 2026 00:19:46 +0000
Message-ID: <604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604457
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219001946.l54HjNtq0zth55Tu0L9UW59KUZZJRIr0lQN2powPnZg@z>

- Announcement: https://discourse.gnome.org/t/gnome-50-7-is-released/40746
- Changelog: https://download.gnome.org/sources/gnome-build-meta/50/gnome-build-meta-50.7.news

Some of the necessary updates are already on `staging-26.05` and/or `release-26.05`.

Package updates that are handled separately as they need to go through staging:

- https://github.com/NixOS/nixpkgs/pull/604266
- https://github.com/NixOS/nixpkgs/pull/604430
- https://github.com/NixOS/nixpkgs/pull/604394

I'd also appreciate a review on the following update, which was already part of GNOME 50.6, but hasn't received a review thus far:

- https://github.com/NixOS/nixpkgs/pull/575749

The changes in this PR don't first go into unstable or 26.11 because both unstable and 26.11 are on GNOME 51. **This is also the last GNOME update that will reach NixOS 26.05.**

Related issues:

- https://github.com/NixOS/nixpkgs/issues/603656
- https://github.com/NixOS/nixpkgs/issues/575925

Previous GNOME update:

- https://github.com/NixOS/nixpkgs/pull/575751

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
    - Verified basic functionality of GNOME in a VM.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. — For `mutter`, `vte`
  - [x] [NixOS tests] in [nixos/tests]. — `nixosTests.gnome{,-extensions}`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604457
base-commit: ef82429495c633bdcd2021b0b42256d16ac9dffe
