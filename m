From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] linuxPackages.dpdk: 17.05.1 -> 17.11.2
Date: Sat, 19 May 2018 14:56:12 +0000
Message-ID: <40774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40774
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- dpdk 17.11.2 is the current LTS; the last non-LTS release is 18.02.1, but no release of odp-dpdk is compatible with it
- dpdk does not depend on libvirt (only its examples do)
- dpdk>=17.08 depends on numactl
- pktgen 3.5.0 is the last release compatible with dpdk 17.11 and 18.02; pktgen 3.5.1 requires dpdk 18.05 (not released yes)
- pktgen unbundled its copy of lua, but it still has to build it from source with a custom patch

/cc maintainers: @abuibrahim @domenkozar

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40774
base-commit: 6ff3291aa43a60e5f0412077b7af41a59cd02277
