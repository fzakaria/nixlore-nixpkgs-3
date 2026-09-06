From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/supplicant: start LAN instances for wired interfaces
Date: Sun, 06 Sep 2026 19:53:03 +0000
Message-ID: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906195303.Hmmzs4YoWQ5h_mZnpi-K_-Xslc2mKUePD475SWXnKHk@z>

The `LAN` udev rule matched `DEVTYPE=="lan"`, which udev never sets, so no `supplicant-lan@` instance ever started for a wired interface. It now matches physical Ethernet devices.

The `WLAN` and `LAN` templates were also wanted by `multi-user.target`. That started a `supplicant-lan@multi-user` instance, which waited five minutes for a device that doesn't exist. udev starts the real ones, so that part is gone.

Two more things that came up while testing: interfaces that are already up now get their instance after a rebuild, not only after a reboot. And an interface with its own config takes over cleanly from the catch-all, before that both wanted the same control socket.

Fixes #559964.

`nixosTests.supplicant` is new and passes on x86_64-linux with sandboxing, also with predictable interface names. Still open: it doesn't start on wucke13's hardware and I can't reproduce that in a VM.

Assisted by Claude Code (Claude Fable 5.1) and Codex (GPT-6) for the fix, the tests and the wording.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/560660
base-commit: 0bb96917c7a6f4df4a572dab6e584c67394a7f65
