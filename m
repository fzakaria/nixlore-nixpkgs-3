From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/kubernetes: dashboard lockdown
Date: Tue, 19 Jun 2018 09:47:42 +0000
Message-ID: <42217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42217
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kubernetes dashboard currently has cluster admin permissions, which is not recommended. See: https://github.com/kubernetes/dashboard/wiki/Access-control.

I've added _minimal granted privileges_ for the Dashboard as per: https://raw.githubusercontent.com/kubernetes/dashboard/master/src/deploy/recommended/kubernetes-dashboard.yaml

A new option is available for re-enabling cluster admin permissions, for those who find that desirable.

To assign other custom privileges to the dashboard, one can add verbatim roles and rolebindings to the addon-manager, using: `services.kubernetes.addonManager.addons`.

What's changed:

- Renamed option "services.kubernetes.addons.dashboard.enableRBAC" to "services.kubernetes.addons.dashboard.rbac.enable"

- Added option "services.kubernetes.addons.dashboard.rbac.clusterAdmin", default = false.

- Setting recommended minimal permissions for the dashboard in accordance with https://github.com/kubernetes/dashboard/wiki/Installation

- Updated release note for 18.09.

----

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
**/nixos/tests/kubernetes/dns.nix**
**/nixos/tests/kubernetes/rbac.nix**

- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42217
base-commit: c89b6f47a739f02f08a9441bd3628463fde3f4e2
