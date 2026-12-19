From: "alsaghir" <alsaghir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virt-manager: fix Wayland app_id by setting sys.argv[0]
Date: Sat, 19 Dec 2026 21:25:54 +0000
Message-ID: <604805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604805
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219212554.I9LIesCfolW0YlQtxsxILarC-_Ko8IVmG6MZXdet2Kg@z>

### Description

`virt-manager` is a Python script wrapped with `wrapGAppsHook4` into `bin/.virt-manager-wrapped`. Because the kernel passes the wrapped script path to the Python shebang, `sys.argv[0]` becomes `.virt-manager-wrapped`, which GTK3 uses for `prgname`, Wayland `xdg_toplevel.app_id`, and X11 `WM_CLASS`.

The previous `StartupWMClass=.virt-manager-wrapped` workaround in `virt-manager.desktop` does not match on KWin 6 Wayland (leading-dot `app_id` fails desktop-file lookup), causing a missing/generic Wayland window and Alt+Tab icon.

This change:
- Injects `sys.argv[0] = "virt-manager"` into `$out/bin/virt-manager` in `postInstall` (matching the mechanism used by `wrapPythonPrograms`), restoring upstream `prgname` / Wayland `app_id` (`virt-manager`) and X11 `WM_CLASS` (`virt-manager`, `Virt-manager`) across Wayland compositors and X11.
- Removes the now-obsolete `StartupWMClass=.virt-manager-wrapped` append from `virt-manager.desktop`.
- Supersedes the `StartupWMClass=.virt-manager-wrapped` workaround from #386775.
cc @fpletz @bjornfor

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
GitHub: https://github.com/NixOS/nixpkgs/pull/604805
base-commit: df6f5a57d04cdc522096c1bf0ac39ed5c1b33d8d
