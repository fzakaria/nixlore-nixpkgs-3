From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Update PyPy and FOSS EDA tools
Date: Tue, 13 Aug 2019 23:58:44 +0000
Message-ID: <66596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66596
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I initially started by wanting to just bump `yosys`/`symbiyosys`/`icestorm`/`trellis`/`nextpnr`, but ran into `icestorm` and `nextpnr` being broken due to PyPy being marked as broken. After discussing on IRC with @thoughtpolice and @MostAwesomeDude, I decided to update PyPy and disable its tests for now, as a bunch of tests are already being disabled and it's a significant speed-up for `icestorm` (as documented in 18839e1). `pypy35` becomes `pypy36`, since upstream changed the py3 version they target and I assume nobody particularly wants to use an old beta version of `pypy35`.

The newer version of yosys is required for e.g. [nmigen](https://github.com/m-labs/nmigen).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66596
base-commit: 90f6578ef2050f31fbe070aef60c7a1f6bc06123
