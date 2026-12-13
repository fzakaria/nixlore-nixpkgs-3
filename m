From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitfocus-companion: more customisation over LD_LIBRARY_PATH
Date: Sun, 13 Dec 2026 01:38:18 +0000
Message-ID: <601630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601630
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213013818.zeJTQkT0XiRaMWuw_AlXIynZWYlpk_yNkndV8KLsgpQ@z>

This commit makes the LD_LIBRARY_PATH user customisable, via overrides. This also changes the LD_LIBRARY_PATH in the wrapper to add onto it, instead of completely replacing LD_LIBRARY_PATH.

This change is necessary, as some modules require certain system-libraries to exist in order to function. An example of this is the surface-midi module, which require alsa.
I am also working on updating the pulseaudio-server module, which requires pulseaudio.
Furthermore I have created a pipewire-server module, which requires pipewire.

This pr DOES NOT add all those libs. Instead it just provides a way for users to add libs via overrides, as there might be many more modules, which require libraries and it is unclear how many users would be using those modules in the first place.

supersedes: #591916

@Tiebe What do you think of this?

https://github.com/NixOS/nixpkgs/pull/591916#pullrequestreview-6015995946

Confirmed working via home-manager:
```nix
{config, lib, pkgs, nixpkgs-companion, ...}:

let 
 companion = nixpkgs-companion.pkgs.bitfocus-companion.override (previous: {
    moduleLibraries = (previous.moduleLibraries or []) ++ [
      pkgs.udev
      pkgs.libusb1
      pkgs.alsa-lib
      pkgs.libpulseaudio
      pkgs.pipewire
    ];
  });

in
{
  systemd.user.services.companion = {
    Service = {
      ExecStart = "${lib.getExe companion} --extra-module-path ${config.home.homeDirectory}/Projects/Companion/dev-modules";
    };
  };
}
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601630
base-commit: 8beae67cd6cfa4cae678a405d35cfea4c3ad31a6
