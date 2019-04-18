From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Backport "Prometheus pushgateway 0.4.0 -> 0.8.0 & module" to release 19.03
Date: Thu, 18 Apr 2019 12:20:07 +0000
Message-ID: <59832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59832
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I would like to use the latest prometheus pushgateway on NixOS. So this backports the following PRs to `release-19.03`:
* https://github.com/NixOS/nixpkgs/pull/55982  `prometheus-pushgateway`: 0.4.0 -> 0.7.0
* https://github.com/NixOS/nixpkgs/pull/59608: `prometheus-pushgateway`: 0.7.0 -> 0.8.0
* https://github.com/NixOS/nixpkgs/pull/59676: adds the `services.prometheus.pushgateway` module.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59832
base-commit: 1cbe0fe1726fb88555d506f60e2334e435c9e72a
