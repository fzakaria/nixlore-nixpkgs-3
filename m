From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Wed, 31 Oct 2018 12:46:07 +0000
Message-ID: <49516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In accordance with Kubernetes defaults as per >v1.11, I've updated the Kubernetes DNS addon to provide CoreDNS instead of Kube-DNS.

See: https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG-1.11.md#sig-cluster-lifecycle

The kubernetes specs for the CoreDNS components are heavily based on this template:
https://github.com/coredns/deployment/blob/master/kubernetes/coredns.yaml.sed

I've made an effort of preserving the current container-ports in use, for backward compatibility:
DNS: 10053
Health: 10054 (not exposed)
Metrics: 10055

Also in this PR is a release note section which should explain some gotchas and details about the DNS-addon migration.

###### Things done

CoreDNS has been deployed as presented in the PR to our staging cluster for 3 days now and so far testing looks good. We've had no issues.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49516
base-commit: 7d24cf8ea99cb869193fef4553353e77594f329c
