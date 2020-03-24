From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/systems: Add Genode platform definitions
Date: Tue, 24 Mar 2020 14:17:30 +0000
Message-ID: <83292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83292
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Genode](https://genode.org) is a post-UNIX operating system framework featuring capability-based security, user-mode drivers, and a kernel-agnostic system ABI. Genode can emulate enough of POSIX that a significant portion of Nixpkgs should work in theory. For demonstrations of Genode on x86 and ARM see the following recordings from FOSDEM'20: https://fosdem.org/2020/schedule/event/uk_sculpt/ https://fosdem.org/2020/schedule/event/uk_genode_armv8/.

This patchs adds the `x86_64-genode` and `aarch64-genode` systems to `lib/systems`. According to [RFC0046](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md) this will be a tier 7 platform, no support, just simple platform definitions. Adding definitions here allows toolchain and porting work to be done in overlays and flakes without relying on a pinned Nixpkgs revision. Even if it takes a long time to port packages over to `platforms.genode` having a cross `stdenv` is useful for native Genode development.

Porting Nix to Genode has been tried [before](https://media.ccc.de/v/nixcon2015-8-en-Lightning_Ignite_talks_day_1#t=759), however I don't believe it is practical for the foreseeable future. It is however possible to build a Genode hypervisor system with NixOS guest VMs within a single expression, so cross-compilation is still useful.

###### Things done

I have a working LLVM toolchain and I'm building simple systems that I can boot on my laptop.
The toolchain overlay is at https://git.sr.ht/~ehmry/genodepkgs/tree/master/overlay/. I would like to upstream any LLVM patches I make, so I would prefer to keep the toolchain patches in an overlay until that happens or the situation changes.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83292
base-commit: 66172a2ea4fa28e9a8692a6ad2adad7b65d0fe16
