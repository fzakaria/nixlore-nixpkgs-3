From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qbittorrent: add python as a runtime dependency for tracker search
Date: Thu, 11 Apr 2019 02:30:35 +0000
Message-ID: <59293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59293
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This change wraps qbittorrent with python as a run-time dependency. This ensures that python is included in the resulting closure for tracker search support.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS (aarch64_linux, built with guiSupport = false)
   - [x] Arch Linux (x86_64-linux)
   - [ ] macOS
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
   - [x] qbittorrent-nox (requires building with guiSupport = false)
   - [x] qbittorrent
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
   - 387 224 920  bytes &rarr; 451 423 776 bytes
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59293
base-commit: 16b448ebc018292fe8658d87655980777d575d16
