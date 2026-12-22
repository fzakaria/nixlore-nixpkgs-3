From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pipewire: auto-add requred plugins from wireplumber configs
Date: Tue, 22 Dec 2026 09:24:38 +0000
Message-ID: <605929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605929
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working with a project that generates both a pipewire filter chain and a wireplumber script, trying to figure out how to simplify adding the resulting service configs to my system, and I noticed something interesting.

The options [`services.pipewire.configPackages`] and [`services.pipewire.wireplumber.configPackages`] were added in #282377, and in that PR's description it says the following about the wireplumber option:

> In the case of wireplumber, added config and lv2 packages get added for pipewire as well, since config packages for wireplumber are likely to have config files for pipewire as well.

Notably, any packages added to [`services.pipewire.wireplumber.configPackages`] are also made available to the pipewire service, the same as if it were added to [`services.pipewire.configPackages`] as well. However, while that PR mentions lv2 packages being made available to the pipewire service, that handling was not added until #291513, and notably, that PR only adds lv2 plugins specified by `<package>.requiredLv2Packages` (and likewise `<package>.requiredLadspaPackages` for ladspa plugins) to the pipewire service **only** for packages added to [`services.pipewire.configPackages`]. This means that adding a config package *just* to [`services.pipewire.wireplumber.configPackages`] will cause any pipewire configs in that package to be added to the pipewire service, but not the required plugins for that config.

This PR reworks the pipewire module so that it adds all of the plugins marked as required for all of the config packages that get passed to the service. Notably, the wireplumber module was already written to do this by defining the local `configPackages` value to the full set of packages exposed to the service, so I simply made the pipewire module do the same. I didn't change anything in relation to the explicitly-added plugins (via the `extraLv2Packages` and `extraLadspaPackages` options for both pipewire and wireplumber), as at that point we should probably ask why these options are split in the first place, and I don't really want to touch all of that with this PR. This is intended to be a minimal change to fix an issue that *shouldn't* break backwards-compatibility (and therefore should be able to be backported to the recently released 26.11).

[`services.pipewire.configPackages`]: https://search.nixos.org/options?channel=unstable&query=services.pipewire.configPackages&type=options#show=option%253Aservices.pipewire.configPackages
[`services.pipewire.wireplumber.configPackages`]: https://search.nixos.org/options?channel=unstable&query=services.pipewire.wireplumber.configPackages&type=options#show=option%253Aservices.pipewire.wireplumber.configPackages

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605929
base-commit: a8aa923cd8a5d1f37346b94471ddf20609d5c271
