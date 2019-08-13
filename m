From: "AtkinsChang" <AtkinsChang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] minikube: 1.2.0 -> 1.6.2
Date: Tue, 13 Aug 2019 17:59:04 +0000
Message-ID: <66578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66578
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upgrade to [`v1.6.2`](https://github.com/kubernetes/minikube/releases/tag/v1.6.2) and fix bugs in previous version:
- fix building errors and use `buildGoModule` for `docker-machine-kvm2`
- fix `minikube` bugs running on `nixos` cause by `exec /bin/bash` command
- separate `docker-machine-hyperkit` from `minikube` like what `docker-machine-kvm2` did

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66578
base-commit: b0737acd28332cc178db8c130cd5e0c47e2a5917
