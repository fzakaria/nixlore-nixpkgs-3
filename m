From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] powerchute-serial-shutdown: init at 1.6.1.301
Date: Thu, 24 Sep 2026 20:27:11 +0000
Message-ID: <566629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566629
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260924202711.gNHRbAcb0gO1kFu4hNDoe6_BH6huHB9XgvAtztotgZI@z>


Adds `powerchute-serial-shutdown`, APC/Schneider Electric's PowerChute
Serial Shutdown (PCSS) agent: a Java-based daemon that monitors a
directly-connected (USB or serial) Smart-UPS/Easy UPS device and performs a
graceful shutdown of the host on power events.

Homepage: https://www.se.com/us/en/download/document/SPD-PCSS_LNX_EN/

The upstream RPM's bundled JRE and two vendor `.so`s are patched via
`autoPatchelfHook`. Since the RPM writes mutable state (`pcssconfig.ini`,
logs, `m11.cfg`) next to its own read-only install prefix, which the Nix
store doesn't allow, both `powerchute-serial-shutdown-config` and
`powerchute-serial-shutdown-agent` instead run from a state directory
(`$STATE_DIRECTORY`, falling back to `$XDG_STATE_HOME` or
`~/.local/state/powerchute-serial-shutdown`) populated with symlinks to the
static application files on first run.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

This PR description was drafted with the assistance of Claude Sonnet 5
(claude-sonnet-5), reviewed and understood by me before submission, per
the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566629
base-commit: c68685782edb8508707f3bc163027efe7e150d66
