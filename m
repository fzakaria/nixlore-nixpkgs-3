From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] Libreoffice 6 (works, but I don't like one test I disabled)
Date: Thu, 01 Mar 2018 00:19:11 +0000
Message-ID: <36149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36149
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

LibreOffice Fresh 6.0.1.1

Why not a direct push?
* ~Maybe I will clean up some rendering tests — I have improved the font handling, now it works~ nope, rendering tests also fail for reasons other than fonts
* I have disabled a test that seems to be about data correctness and not about rendering. Any feedback?

See #36111 for the progress log and links about the test.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS (actually, not exactly, but doesn't matter)
   - (N/A) macOS — unsupported platform
   - [ ] other Linux distributions
- (N/A): Not tested via NixOS test(s) — none applicable
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36149
base-commit: 31eb999cb9ae14d99fa441a66d71a3844dd4ac6b
