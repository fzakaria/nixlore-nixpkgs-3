From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.fix-airflow: fix dependencies
Date: Thu, 13 Feb 2020 07:16:41 +0000
Message-ID: <79989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79989
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
builder for '/nix/store/wn5zlcghm9v1lg07amalwy9v5fcw01hm-python3.7-apache-airflow-1.10.5.drv' failed with exit code 1; last 10 log lines:
  adding 'apache_airflow-1.10.5.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./apache_airflow-1.10.5-py2.py3-none-any.whl
  Requirement already satisfied: tenacity in /nix/store/87cfm9c4hbh0yz2vyxydgsm8p2rsf17m-python3.7-tenacity-6.0.0/lib/python3.7/site-packages (from apache-airflow==1.10.5) (6.0.0)
  ERROR: Could not find a version that satisfies the requirement jinja2<2.11.0,>=2.10.1 (from apache-airflow==1.10.5) (from versions: none)
  ERROR: No matching distribution found for jinja2<2.11.0,>=2.10.1 (from apache-airflow==1.10.5)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79989
base-commit: 984eb944960fcf1060a732e23e739fee47b2ca97
