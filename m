From: "AerialX" <AerialX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] MSP430 debug stack
Date: Sun, 31 Mar 2019 00:28:13 +0000
Message-ID: <58600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58600
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

mspdebug has support for loading `libmsp430.so` at runtime to use [TI's vendor driver](https://www.ti.com/tool/MSPDS) for interfacing with debug/jtag hardware, which has better/additional support for their devices.

###### Questions

- Is including the binary distribution appropriate here? It has additional proprietary support, is ahead of the open source release, but is kind of ugly and unfree. The idea is that if you need it, you can use `pkgs.mspdebug.override { mspds = pkgs.mspds-bin; }` to get it. Attempts to contact them about updating the open-source version were deflected.
- `enableMspds` is currently `? false` in #58598, so this won't be used by default. Would it make sense to change that default?
- Is the patch alright? The package is messy vendor code based on an outdated boost and doesn't compile otherwise. [There's some discussion on why it's necessary](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=224094#c4).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58600
base-commit: 8d0340aee5caac3807c58ad7fa4ebdbbdd9134d6
