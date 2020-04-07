From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] hy: 0.17.0 -> 0.18.0
Date: Tue, 07 Apr 2020 20:00:23 +0000
Message-ID: <84661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84661
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Hy is out of date in nixpkgs and hy has deprecated Python 2 support, so we can update to 0.18.0 and make it a Python 3 application.

###### Things done
Updated hy package to latest release and to use python3Package.
Setup tests with checkPhase and can run them manually in a nix-shell, but they don't seem to get run properly during nix-build, so set `doCheck  = false`

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84661
base-commit: a2669234d60f4a30f4302570e059b8230158330d
