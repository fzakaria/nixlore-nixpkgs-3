From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hardinfo2: give the root helper the tools it needs
Date: Sun, 06 Sep 2026 20:15:33 +0000
Message-ID: <560671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560671
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906201533.WZR0btoTw3zCWNO0Std18DqhLAmDfWqyyqtLbopqTDI@z>

`hwinfo2_fetch_sysdata` fails when the package's systemd unit starts it because it does not receive the NixOS service `PATH`. That leaves `awk`, `chmod`, `grep`, `cat`, `chown`, `modprobe` and `dmidecode` unavailable, producing the errors in the issue log. The helper now has a wrapper with the tools it uses, as `hardinfo2` itself already does.

Fixes #541297.

Built on x86_64-linux with sandboxing. Running the helper with an empty environment as root reproduces the "command not found" errors from the issue before the fix; after it, the script completes and writes `/run/hardinfo2/systype` and the data files. The new `nixosTests.hardinfo2` starts the service in a VM and checks the same, it fails without the wrapper.

Assisted by Claude Code (Claude Fable 5.1 for the fix, Claude Opus 5.6 for the VM test) and Codex for wording.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/560671
base-commit: c1ca1da56d3161427cbfce38da55c584b8a02c3c
