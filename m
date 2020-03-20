From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpcs3: 0.0.6-8187-790962425 -> 0.0.8-9300-341fdf7eb
Date: Fri, 20 Mar 2020 14:15:48 +0000
Message-ID: <82998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82998
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Resolves https://github.com/NixOS/nixpkgs/issues/82954

See: https://github.com/NixOS/nixpkgs/issues/65399

Took the chance to update the version as well as the Qt build stuff.

While there is a tagged 0.0.9 release, it requires a Qt version >= 5.14 and the latest version we seem to package is 5.12.

cc @dali99. Build was tested and emulator starts up, not intensely tested because I don't have the required images to run anything with it. Maybe you could give that a shot?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  575256384 -> 402994504
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82998
base-commit: 78104ad2daf340d7471bd8c34f62d754e941e27f
