From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Sun, 27 Sep 2026 09:18:55 +0000
Message-ID: <567389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927091855.2Cc_wlsTFK3eJoPBBH1XtZVojPVMzr-ACW4ZSUjsU9g@z>

A significant chunk of the GRUB config was being assembled via a large `cat <<EOF` in bash code, just so some things could be substituted in at build-time (commands to load theme fonts, formed by running `find`). Doing it this way required escaping of any grub variables, otherwise they would try to resolve as shell variables during the `cat`. The `find`s also need to get executed multiple times.

`pkgs.writers.writeText` the config into a static file instead. For the things that need to be substituted in, use placeholders in the config, determine the required value of them once, then use `envsubst` to insert them.

This also moves the `grub-script-check` call to right after we do the substitutions, and before we set up the rest of the GRUB installation. No point in delaying this until after abunch of unrelated stuff has been done.

And because it helped me with debugging things: When `grub-script-check` finds an error with the final config (which spits out a line number), print the config with line numbers.

---

Successfully ran all `nixosTests.installer` that aren't marked broken on x86_64-linux. If there's anything else I can do to check this, please lmk.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  Everything I do is 100% Human :green_heart:, `#NoAI`

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567389
base-commit: bbdc3f0704df23ff7e523a4bbb1ae7dbc204d8af
