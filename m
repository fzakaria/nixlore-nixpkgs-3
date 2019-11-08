From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Fri, 08 Nov 2019 21:03:21 +0000
Message-ID: <73074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Apache Airflow is a widely used workflow tool. https://github.com/apache/airflow

Two PRs precede this one:
 -  #44028 Stalled because it had a really long list of dependencies and did not reuse existing python packages
 - #65026 Stalled because handling of py27 and py3k at the same time required a lot of decision making and touched on important Python ecosystem decisions not yet made: https://discourse.nixos.org/t/scaling-the-python-package-set-in-nixpkgs/3749

This PR builds on #65026 but avoids the py27 question completely by making it py3k only and patching airflow to be able to use the version of pendulum already in nixpkgs.

###### Things done

 - Squashed #65026 onto one commit and the update from 1.10.3 to 1.10.5 onto another commit.
 - Got rid of all import path rewriting and py27 conditionals for apache-airflow

- [ x ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ x ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73074
base-commit: 74edb58ad19225222a72c14bb37f3b42e5f0a344
