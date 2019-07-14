From: "ChrisWills" <ChrisWills@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add modprobe.d config options for stage 1 (initrd)
Date: Sun, 14 Jul 2019 17:53:34 +0000
Message-ID: <64737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64737
X-GitHub-Login: ChrisWills
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I am using Nixos as a Qemu/KVM hypervisor and in order to do PCI-passthrough, I need fine grained control over /etc/modprobe.d/nixos.conf in both the main system and during the stage 1 boot (initrd). A common pattern is to put a line like the following in /etc/modprobe.d/nixos.conf (in both stage 1 and stage 2):
`options vfio-pci ids=1000:0072`

Without this line in stage 1, the normal driver for the device gets attached in stage 1 and persists into stage 2.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64737
base-commit: 8671386768dcb2a9c0927fc6246873a5b3e1abca
