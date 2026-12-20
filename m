From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] home-assistant-custom-components.solar_illuminance: init at 6.1.0, home-assistant-custom-components.illuminance: remove obsolete
Date: Sun, 20 Dec 2026 17:46:47 +0000
Message-ID: <605141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605141
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Illuminance](https://github.com/pnbruckner/ha-illuminance) is marked obsolete
upstream in favour of [Solar Illuminance](https://github.com/sibartlett/ha-solar-illuminance),
a fork renamed to a new domain (`solar_illuminance`) so the two can be installed
side by side.

This switches to it:

- Adds `home-assistant-custom-components.solar_illuminance` at 6.1.0 and runs its
  upstream suite: 78 passed. The entity-registry snapshot test is disabled — its
  snapshot predates HA 2026.12's `compat_name` field.
- Removes the obsolete `home-assistant-custom-components.illuminance`, keeping the
  name as an alias that warns on instantiation and points at the replacement:

  ```
  evaluation warning: home-assistant-custom-components.illuminance is obsolete
  upstream and has been replaced by home-assistant-custom-components.solar_illuminance.
  It is a different integration with a different domain (`solar_illuminance`),
  so the Home Assistant config entry has to be migrated too.
  ```

  The alias returns the new package so existing configurations keep evaluating;
  `config.allowAliases = false` drops the attribute. Passing `lib` into
  `custom-components/aliases.nix` is what makes `lib.warnOnInstantiate` reachable
  there.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: AI assistance disclosure is in the PR body and in the commit trailer.
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Maintainer

- [x] I am a maintainer of the packages I'm adding or updating.

AI assistance: the derivation was drafted with `pi` (model `deepseek-v4.1-flash`)
and verified by building and testing it locally before submission.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605141
base-commit: 0e246b9ab445ee3e9fe1cfda9143f7a9e349b6ea
