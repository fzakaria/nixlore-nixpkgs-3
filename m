From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rayforge: 1.11.2 -> 1.14.0
Date: Thu, 12 Nov 2026 16:29:37 +0000
Message-ID: <587263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112162937.YvdqHzleIXDXlp79wEG0-YEvEGtqjbPyTRm02ZNvMBw@z>

Updates rayforge to 1.14.0: https://github.com/barebaric/rayforge/releases/tag/1.14.0

- `python3Packages.ruida-pa`: 0.22.0 -> 0.24.0. Rayforge 1.14 imports it as `ruida_pa.*`, the package layout introduced upstream in 0.24. Drops the `bokeh` relax, since nixpkgs now has bokeh 3.10.
- `python3Packages.raydriver`: init at 1.3.2, the version rayforge 1.14.0 pins. New rayforge dependency (Rust machine drivers with Python bindings). 368 upstream tests pass; 17 are disabled with a comment because serial port enumeration panics in the sandbox, which has no `/sys/class/tty` (the daemon round-trip tests fail through the same path).
- `rayforge`: 1.11.2 -> 1.14.0. Adds the new `raydriver` and `threadpoolctl` dependencies. 7930 tests pass; 2 discovery tests are deselected for the same `/sys/class/tty` reason.

The earlier `python3Packages.raygeo: fix build` commit was dropped: master has since fixed raygeo and moved it to 1.76.0, exactly the version rayforge 1.14.0 pins.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  `nixpkgs-review rev HEAD --package rayforge --package python3{,13}Packages.{raydriver,ruida-pa}`: 5 packages built, 0 failed.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

### Automation/AI disclosure

Per the [automation/AI policy], disclosed separately from the commits: these changes and this description were written with Claude Code (claude-opus-5-5, and claude-opus-5-6 for the raydriver review changes), which is also recorded as an `Assisted-by:` trailer on every commit.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587263
base-commit: 9ca3406ea94d0ded07809a14d044bf88f730cac3
