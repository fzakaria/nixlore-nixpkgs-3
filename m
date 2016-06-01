From: "abuibrahim" <abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] dpdk: refactor to allow building extapps
Date: Wed, 01 Jun 2016 23:52:09 +0000
Message-ID: <15912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15912
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These patches enable building external DPDK apps like pktgen. The primary output can now be used as RTE_SDK root.

Kernel modules are split into "kmod".

All apps and examples are bundled together and copied to bin thus ending up on PATH.

After adding the missing dependencies vm_power_mgr is now built into "examples" output.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15912
base-commit: 05cdb0f621240d7e5815ffdb3af814872eb4d6fd
