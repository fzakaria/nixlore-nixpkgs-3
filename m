From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Sat, 27 Oct 2018 06:45:25 +0000
Message-ID: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Newer vagrant version available.
* libvirt support was already tried to achieve like in  #19202, also this PR partly obsoletes #26202 with the difference that this does not build and install the vagrant-libvirt plugin but enables one to install it by ```vagrant plugin install vagrant-libvirt```###### Things done
* closure size
  * vagrant without libvirt
  ```
  nix path-info -rS $(which vagrant) | awk '{print $2}' | paste -sd+ | bc
  6355939856
  nix path-info -S $(which vagrant) | awk '{print $2}' | paste -sd+ | bc
  252213208
  ```
  * vagrant with libvirt
  ```
  nix path-info -rS $(which vagrant) | awk '{print $2}' | paste -sd+ | bc
  11342383160
  nix path-info -S $(which vagrant) | awk '{print $2}' | paste -sd+ | bc
  551161720
  ```
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip --against 591ba7335bae245733777c1c4eeedb4d34ef57af"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49220
base-commit: dbb2aa143a3d1a64797e7f9d48bd8fcbb2f9c536
