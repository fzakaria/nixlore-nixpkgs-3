From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.retworkx: init at 0.3.3
Date: Fri, 10 Apr 2020 22:05:28 +0000
Message-ID: <84945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84945
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
``python3Packages.qiskit-terra`` is switching from ``pythonPackages.networkx`` to ``pythonPackages.retworkx``. I've preliminarily tried to package this thing, but it's somewhat nasty/difficult b/c it's written in Rust then bound to Python via [PyO3](https://github.com/PyO3/pyo3). PyO3 requires Rust nightly (https://github.com/PyO3/pyo3/issues/5), which obviously isn't available in Nix releases.

So my options are:
1. Hack some way of compiling this library together
2. Fetch Wheel from PyPi: https://pypi.org/project/retworkx/#files

**2** seems simpler, but the issue is supporting the DIZZYING array of combinations of "python interpreters", "ABIs", and "platforms". Each needs to be specified to get the correct file. Anyone have any recommendations? Best I can find is: https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/development/python-modules/tensorflow-tensorboard/1/default.nix#L21-L31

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
GitHub: https://github.com/NixOS/nixpkgs/pull/84945
base-commit: 5bca1a7664f1769678b2dd8ad0976581a86cda0a
