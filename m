From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: increase parallelism on aarch64
Date: Thu, 23 Jan 2020 06:00:19 +0000
Message-ID: <78347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78347
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The [chromium build on hydra][] for aarch64 is regularly timing out after two days. With the [current configuration of `nix.buildCores = 2`][c2.large.arm configuration] and the chromium parallelism limit halving that, it's being run on a single core of the 32-core builder.

Opening as a draft for discussion, since reconfiguring the builders to use more than 2 cores per build might be justifiable if we assume most software will make good use of them.

[c2.large.arm configuration]: https://github.com/grahamc/packet-nix-builder/blob/165dd658d2232c4e96879a7e6c8579b5d56e9a13/instances/c2.large.arm.nix#L20

[chromium build on hydra]: https://hydra.nixos.org/job/nixpkgs/trunk/chromium.aarch64-linux

cc @grahamc

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78347
base-commit: d1ba7dae91d691d1f14a9aa361138acef1f2ac7f
