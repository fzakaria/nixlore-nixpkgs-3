From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autorandr: allow profiles without a mode
Date: Sun, 06 Sep 2026 19:41:45 +0000
Message-ID: <560656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560656
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906194145.5u9f81l7LhG79z-F2khGPv95XHNoP_O_hjQSnDOfGgA@z>

autorandr needs `mode` on every enabled output to compute the framebuffer size and crashes with `KeyError: 'mode'` otherwise. The NixOS module leaves `mode` optional, so profiles like the one in the issue fail to apply. When a mode is missing, autorandr now skips the framebuffer hint and lets xrandr choose (upstream issue phillipberndt/autorandr#305).

Fixes #557674.

Built on x86_64-linux with sandboxing. I generated the profiles from the issue with the NixOS module and applied them in dry-run mode through autorandr's own code. The original package raises the `KeyError`; the patched one prints the expected xrandr command.

Assisted by Claude Code (Claude Fable 5.1) for the issue, fix and tests, and Codex for wording.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560656
base-commit: f61960521f2c87ce46c1f8769f208ca54dffbdd6
