From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubernetes: 1.14.0 -> 1.14.1
Date: Tue, 30 Apr 2019 13:44:06 +0000
Message-ID: <60488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60488
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Bump kubernetes.

###### Things done

Ran tests locally:
```
nix-build nixos/release.nix -A tests.kubernetes.dns.singlenode -A tests.kubernetes.dns.multinode -A tests.kubernetes.rbac.singlenode -A tests.kubernetes.rbac.multinode

/nix/store/2lw8z03wbrn33kbl92jbkzy15cyfrd1c-vm-test-run-kubernetes-dns-singlenode
/nix/store/b3layq239cj4i5lkplv4bxkx1fvgz807-vm-test-run-kubernetes-dns-multinode
/nix/store/5nxvylc1brk1z9synhlxq6flv5qmdgcs-vm-test-run-kubernetes-rbac-singlenode
/nix/store/mapxdsc78pw47hym00ahj6qzqjyl32nb-vm-test-run-kubernetes-rbac-multinode
```

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60488
base-commit: fe41fdc3cbead4b3069173aa9c8c93bb0df0dee2
