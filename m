From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] soundfont-fluid: change source; soundfont-fluid-musescore: init at 2.2
Date: Thu, 24 Dec 2026 03:00:50 +0000
Message-ID: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224030050.o3EUpOinwi-nyR_UHsR5Tq2iOrUR-RrnDY1JFCgIzJM@z>

nixpkgs is the only repo I could find that uses the patched version of FluidR3. That makes us special, but also weird. Every other repo uses the 'original' soundfont with the unpatched violin soundbank, so let's align with that. Created a new package for the patched version in case users want to use that instead. That one creates a symlink so you can easily override it in one of the consumer packages. E.g.,:
``` nix
ecwolf.override { soundfont-fluid = soundfont-fluid-musescore; }

ss14-launcher.override {
  soundfont-path = "${soundfont-fluid-musescore}/share/soundfonts/FluidR3_GM2-2.sf2";
}

openttd.override {
  soundfont-fluid = soundfont-fluid-musescore;
  soundfont-name = "FluidR3_GM2-2";
}
```
- `soundfont-fluid` 3.1 installs `FluidR3_GM.sf2` and `FluidR3_GS.sf2`. The source is Debian's orig tarball, since the original download is gone.
- `FluidR3_GM2-2.sf2` stays as a symlink to `FluidR3_GM.sf2`, because many configs outside nixpkgs use that path, including the default of home-manager's `services.fluidsynth`. In-tree users are switched to the new name. I'd like to remove that symlink eventually.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606757
base-commit: 8840c05b332d54c07edcf7f78ad20945c62d9ae0
