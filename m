From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Refactor ~200 package from python-packages.nix -> python-modules
Date: Mon, 15 Oct 2018 17:14:07 +0000
Message-ID: <48471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48471
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

Strictly moving package to `python-modules`. Did not attempt to upgrade package unless it added python 3 support or was broken. Also converted `fetch...` to `fetchPypi` to make future upgrades easier. All packages have been tested in sandbox mode to build properly.

As of the last edit there are ~456 remaining packages.
```
grep "buildPythonPackage" python-packages.nix | wc
    456    2322   18504
```
General steps taken:
 - added any missing meta information (license, description, homepage)
 - `fetch...` -> `fetchPypi`
 - `name = "something-1.0.1";` ->`version="1.0.1"; pname="something";`
 - kept `pkgs` reference (would have taken a lot of time to refactor out)
 - `!isPy27` -> `isPy3k`
 - moved disabled next to version, pname.
 - remove `platforms.all` let `buildPythonPackage` determine

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48471
base-commit: 7414ec1fa0e6d41d7fcfc2ffb9405455b4239edc
