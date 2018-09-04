From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Prometheus: upgrade configuration module to use the 2.x package
Date: Tue, 04 Sep 2018 21:52:07 +0000
Message-ID: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although it's not possible to migrate an existing 1.x to 2.x this upgrade seems appropriate because there are no more 1.x docs available online and the configuration format changed without backward compatibility letting people installing it having serious issues.

This upgrade is conservative: it keeps all the old configuation items without introducing new ones that may be preferable to configure "alertmanager service discovery" optional feature. (It's possible to configure it specifying a configuration file)

I've personally spent some ours finding out that the configuration error reported by the prometheus daemon on my installation was really a misconfiguration due to the use of the old prometheus 1.x by the configuration module, despite the fact that the prometheus 2.x it's already available in nixpackages.

###### Motivation for this change

Configure a version of the prometheus services that you can actually find documentation for.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46069
base-commit: a36b861f804e0645fea97f39cc3a09985813938e
