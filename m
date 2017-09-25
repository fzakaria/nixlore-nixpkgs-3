From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] msr-tools: nixos module to avoid CPU throttling
Date: Mon, 25 Sep 2017 07:03:50 +0000
Message-ID: <29764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29764
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The BIOS on the Dell Latitude E6x00 series is badly broken (despite 38 tries at getting a working version) and the BIOS *will* throttle the CPU even with just a little load.

This PR keeps kicking the CPU into the maximum power state to avoid any kind of throttling.

As a consequence the hardware will get QUITE hot, but at least it will perform.

I'm not entirely sure what is the best way to ship a feature that is capable of physically harming the hardware. Do we need more warnings?

Additionally, I don't know if the magic numbers being written to the registers will also work on other CPUs/BIOSes.

I could make the registers configurable (or hide them behind a model variable that sets them in case anyone has any good ideas.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29764
base-commit: 5aae21daea76287a15f3d936575d43e23662b221
