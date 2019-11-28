From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests/wireguard: init wg-quick
Date: Thu, 28 Nov 2019 15:42:16 +0000
Message-ID: <74504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74504
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While updating `wireguard-tools` in https://github.com/NixOS/nixpkgs/pull/74347 I missed a new dependency in `wg-quick`, and my brief testing of `wg-quick` (executing the `wg-quick` binary with no arguments) failed to detect the oversight. Once merged this broke the `wg-quick` module (also on stable! :cry:).

This change adds a simple test for the `wg-quick` module to the `tests/wireguard` folder, that should hopefully avoid similar situations in the future.

**Changes:**

- Duplicate and adapt the existing default wireguard test for wg-quick
- Pull common setup code out into a separate file

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc  @elseym @ericsagnes @Mic92 @globin @Ma27 @iclanzan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74504
base-commit: 66bf75415f4e7a1571d41a2fed11838eb530376b
