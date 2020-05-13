From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubernetes: 1.17.3 -> 1.17.5
Date: Wed, 13 May 2020 16:38:37 +0000
Message-ID: <87749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87749
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Bump kubernetes.

Tests pass locally:
```
$ nix-build -I nixpkgs=. ./nixos/release.nix -A tests.kubernetes.rbac.multinode -A tests.kubernetes.rbac.singlenode -A tests.kubernetes.dns.singlenode -A tests.kubernetes.dns.multinode

/nix/store/xsf1l7227b2f62y17xzrg98lg03g9waa-vm-test-run-kubernetes-rbac-multinode
/nix/store/xjhm33s53b4fmz36p8lq1yi0fngm59wc-vm-test-run-kubernetes-rbac-singlenode
/nix/store/65jjnc445m31ji50v3mhfdlf81v6bdcm-vm-test-run-kubernetes-dns-singlenode
/nix/store/sd98cx1crijr57la8kgqfjz1ffkkzbv4-vm-test-run-kubernetes-dns-multinode
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87749
base-commit: fb5517f5c9e3fa12f038e6f1c2b677b0b040dd47
