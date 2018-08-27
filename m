From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Mon, 27 Aug 2018 10:45:05 +0000
Message-ID: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Big note: Depends on https://github.com/NixOS/nixpkgs/pull/45567 getting merged for PKI bootstrapping to work as intended, and for tests to run clean.

###### Motivation for this change

- kubernetes v1.11 should be part of NixOS 18.09. (#43882)
- security within the cluster should be the default rather than something that needs extra configuration and manual setup. (#43395)

###### This PR includes

1. major refactoring of the nixos/kubernetes module.
2. package upgrade of kubernetes: 1.10.5 -> 1.11.2
3. manual chapter for kubernetes and release notes

The primary focus of the refactoring has been to enforce RBAC (role-based-access-control) and TLS-encryption across all cluster components. This turned out to be a cumbersome task, especially due to secret bootstrapping and exchange, which is not a trivial task. I ended up picking a solution similar to how kubeadm does cluster bootstrap. For any node to successfully join a cluster, a shared key must be manually (by an admin) copied from the master to the node, before the required node certificates can be signed and issued by the master. This is to ensure that any secrets don't end up in the store.

Secondary focus has been to make it easier to enable and disable individual cluster components independently and to make the use of `services.kubernetes.roles` more intuitive and (most importantly) optional.

Unfortunately, upgrade from kube-dns to coredns did not happen as part of this PR. I suspect this will not make it to 18.09, unless somebody finds time to change and test. Similarly, the change from cmdline params to config files will have to wait to a later round.

I hope that this refactoring makes the foundation for further improvements and updates to the module in the future.

fixes #43882, fixes #43395

Thanks to @srhb for much appreciated help and advise during development of this!

@kalbasit @colemickens @steveeJ Can I ask you guys for review help?
I have a GCE cluster running 1 master and 2 nodes, for which you can get testing/playground access on request.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45670
base-commit: 5a4c8092c008f5ae64a9b2bc904242819fb2acfb
