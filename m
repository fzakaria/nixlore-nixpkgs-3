From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: 2.5.1 -> 2.6.0, drop libxcb
Date: Thu, 17 Dec 2026 14:35:12 +0000
Message-ID: <603793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603793
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #599209

- The version bump, hashes, and build adjustments (dropping the removed `./packages/app` and `./packages/desktop` bun filters, adding `--skip-web-ui`) are taken from #603606. This PR additionally drops `libxcb`.
- opencode 2.6.0 pins `@opentui/core` 0.9.18, the first stable release after anomalyco/opentui#2224 (`edb2755d`), which no longer loads `libxcb`.

Draft: LLM assistance was used and is disclosed in the commit trailer; author review is pending.

Testing:

- Built on x86_64-linux: `nix build` succeeded, both fixed-output hashes verified, `versionCheckHook` passed. Sandboxing was off for this build (VM lacks namespaces).
- `opencode --version` (v2.6.0) and `--help` work.
- `libxcb` is absent from the wrapper `LD_LIBRARY_PATH` and not mapped in the running TUI (still present transitively in the runtime closure via `libpulseaudio`).
- Image paste in the TUI (Ctrl+V, PNG on clipboard, no `xclip`/`xsel`/`wl-paste` in `PATH`) works on X11.
- Image paste also works under Mutter 46.2 (GNOME compositor, no data-control protocol advertised) with a PNG on the Wayland clipboard, via Mutter's XWayland clipboard bridge; Wayland-only without XWayland does not paste, as expected without data-control.
- Not tested: `nixpkgs-review`, aarch64, darwin, `opencode serve`/web UI.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603793
base-commit: 1df80b4e835157f8a68163d87a25da9362067295
