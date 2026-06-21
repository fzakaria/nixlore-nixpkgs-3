From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib.checkedDerivation: init
Date: Sun, 21 Jun 2026 00:00:56 +0000
Message-ID: <533770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260621000056.RiC_O5anlKT15Inqh3d-w_RYNZBMeXDtCMUlcCrosSA@z>

Fixes #522442.

Stats diff for `pkgs.hello`:
```json
{
  "attrset": {
    "lookups": "-8.43%",
    "merges": "-20.84%",
    "mergeCopies": "-1.51%"
  },
  "list": {
    "concats": "-28.8%"
  },
  "parser": {
    "expressions": "-0%"
  },
  "memoryBytes": {
    "envs": "-3.87%",
    "list": "-13.1%",
    "sets": "-2.83%",
    "symbols": "+0%",
    "values": "-2.44%",
    "total": "-2.88%"
  },
  "speed": {
    "primops": "-8.03%",
    "functionCalls": "-3.76%",
    "thunksMade": "-6.58%",
    "thunksAvoided": "-6.11%"
  }
}
```
For `pkgs.firefox`:
```json
{
  "attrset": {
    "lookups": "-7.91%",
    "merges": "-17.77%",
    "mergeCopies": "-3.02%"
  },
  "list": {
    "concats": "-10.24%"
  },
  "parser": {
    "expressions": "-0%"
  },
  "memoryBytes": {
    "envs": "-3.11%",
    "list": "-12.33%",
    "sets": "-3.95%",
    "symbols": "+0%",
    "values": "-3.05%",
    "total": "-3.76%"
  },
  "speed": {
    "primops": "-9.48%",
    "functionCalls": "-3.09%",
    "thunksMade": "-5.68%",
    "thunksAvoided": "-5.01%"
  }
}
```
And for a minimal NixOS config:
```sh
NIX_SHOW_STATS=1 \
      nix eval --impure --expr '
      let nixos = import ./nixos/lib/eval-config.nix {
        modules = [ ./nixos/modules/profiles/minimal.nix
          { fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
            boot.loader.grub.devices = ["/dev/sda"]; } ];
      }; in nixos.config.system.build.toplevel
    '
```
```json
{
  "attrset": {
    "lookups": "-1.32%",
    "merges": "-5.94%",
    "mergeCopies": "-3.15%"
  },
  "list": {
    "concats": "-3.97%"
  },
  "parser": {
    "expressions": "-0%"
  },
  "memoryBytes": {
    "envs": "-0.6%",
    "list": "-3%",
    "sets": "-2.69%",
    "symbols": "+0%",
    "values": "-1.07%",
    "total": "-1.75%"
  },
  "speed": {
    "primops": "-1.68%",
    "functionCalls": "-0.51%",
    "thunksMade": "-1.38%",
    "thunksAvoided": "-1.23%"
  }
}
```
Running hyperfine on `pkgs.firefox` with an alpha value of 0.01:
```sh
# before
Benchmark 1: nix-instantiate --eval -E '(import ./. {}).firefox.outPath'
  Time (mean ± σ):      1.234 s ±  0.011 s    [User: 1.006 s, System: 0.216 s]
  Range (min … max):    1.220 s …  1.263 s    25 runs

# after
Benchmark 2: nix-instantiate --eval -E '(import ./. {}).firefox.outPath'
  Time (mean ± σ):      1.205 s ±  0.010 s    [User: 0.987 s, System: 0.205 s]
  Range (min … max):    1.183 s …  1.220 s    25 runs
```
Plugging this into 2PropTTest in a TI84 and testing whether the execution time has decreased, we get a P-value of 3.13 * 10^-13, or 0.000000000000313. Since that's less than the established alpha value, we reject the null and accept the alternative.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533770
base-commit: 6ed7fb7e7d20f39b8f22c4eb2c8aaf14b26484c2
