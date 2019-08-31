From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Add FPGA tools nMigen and Glasgow
Date: Sat, 31 Aug 2019 13:08:15 +0000
Message-ID: <67827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67827
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds two pieces of FPGA-related software (and also bumps/fixes some of the EDA tools as required):

### nMigen

[nMigen](https://github.com/m-labs/nmigen) is the new version of [M-Labs](http://m-labs.hk/)' popular Python-based hardware description language and build system [Migen](https://m-labs.hk/gateware/migen/) (used in e.g. [MiSoC](https://github.com/m-labs/misoc), [LiteX](https://github.com/enjoy-digital/litex), [ARTIQ](http://m-labs.hk/experiment-control/artiq/), [Milkymist](http://m-labs.hk/gateware/m1/), [HDMI2USB](https://github.com/timvideos/HDMI2USB-litex-firmware)...). Although it hasn't received an official stable release yet, it has a compatibility layer for the original Migen and it's already achieved some serious adoption through e.g. Glasgow (described below) and [Minerva](https://github.com/lambdaconcept/minerva) (a free-gateware RISC-V core), and it's rapidly approaching stabilization. It integrates with the FOSS EDA tools already in nixpkgs (`(symbi)yosys`, `icestorm`, `trellis`, `nextpnr`) as well as supporting proprietary vendor toolchains.

### Glasgow

[Glasgow](https://github.com/GlasgowEmbedded/Glasgow) is an FPGA-based adaptable digital interface multitool/"Scots Army Knife for electronics" powered by nMigen that should be in mass production soon. It uses Python software on the host to synthesize, program and communicate with the FPGA on the fly, and communicates with the on-board microcontroller using [libfx2](https://libfx2.readthedocs.io/en/latest/) (which provides both the Python module `fx2` and `fx2tool(1)`, an end-user bootloader recovery program). It's also intended to serve as a Python framework for development of custom applets.

I'm due to receive a preproduction model soon, so I spent the time to get it packaged for Nix. Glasgow has also not seen a proper release yet, but devices are already in the wild and the plan is for it to be updated in a rolling-release fashion from git commits, so this shouldn't be a major issue.

(These projects aren't mine and I've only made a few contributions to both so far, so hopefully this isn't taken as spamminess but rather rationales for inclusion ^^; I've talked with @whitequark and she's fine to see them packaged as-is.)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @thoughtpolice for the yosys/nextpnr changes
cc @FRidh for Python assistance – is there a better way to handle the default `checkPhase` for Python packages unconditionally running the `build_ext` step, even if the build has already been done at an earlier stage?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67827
base-commit: 7f42adf7a2a6ab0f18dd441820f1089a7b2c0cfd
