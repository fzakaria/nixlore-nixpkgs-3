From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terminator: 1.91 -> 1.92
Date: Fri, 01 May 2020 11:31:35 +0000
Message-ID: <86462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86462
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The terminator project has been picked up by a new team and they have started to release new versions. This latest version also makes terminator compatible with python3.

Attempts to close #86415 .

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Open issue: I have to strip out a check for dbus-python to allow installation to proceed. If I look at the patched/wrapped result dbus-python is correctly added, so for me it didn't seem to cause any problems. A similar thing seems to have been done in https://github.com/NixOS/nixpkgs/commit/3a1033c6d95d2f2dac18b3c8495173716c2b68e3 .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86462
base-commit: 998ac52f0acaa3686a5fff6ff9f6f735ebb66d32
