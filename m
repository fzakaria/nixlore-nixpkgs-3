From: "SimplyMao" <SimplyMao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/niri: support oo7 as secret service
Date: Tue, 29 Dec 2026 15:19:51 +0000
Message-ID: <608972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608972
X-GitHub-Login: SimplyMao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229151951.yJ9sCUDp4UuIQf3v7JZHq1eKkowmiQHZjUUIBUKNhJ8@z>

Assisted-by: Claude Code (Claude Opus 5.6)

Niri 26.12 lists oo7 as its preferred Secret portal. This change adds support for using oo7 in the Niri NixOS module.

By default, oo7 is now enabled and handles the Secret portal. Existing gnome-keyring keyrings are migrated to oo7 at first login. Users can still explicitly enable gnome-keyring by setting services.gnome.gnome-keyring.enable = true;. Note that passwords saved in oo7 after switching will not carry over when switching back to gnome-keyring.

Users who previously disabled gnome-keyring will now get oo7 enabled by default, unless they also explicitly set services.oo7.enable = false;.

Related: #551099, which changes the same gnome-keyring setting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

## Additional testing
Ran custom VM tests on x86_64-linux (not part of nixos/tests):

- Verified that the Secret portal works with oo7.
- Verified that the Secret portal works with gnome-keyring.
- Verified unlocking through greetd, including after a reboot.
- Verified migration from gnome-keyring to oo7.
- Verified switching back to gnome-keyring. Passwords saved in oo7 after switching do not carry over.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/608972
base-commit: c0eafb79b26b6750abc8e131123b2c407ecdcc4b
