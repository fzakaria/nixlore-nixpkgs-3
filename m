From: "dredozubov" <dredozubov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Mon, 23 Mar 2020 14:48:06 +0000
Message-ID: <83219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Helm 2 and 3 are architecturally different and there are lots of projects still using helm 2. It makes sense to be able to build the last version of Helm 2 as well as Helm 3.

###### Things done

* split `kubernetes helm` to `kubernetes-helm2` and `kubernetes-helm3`
* default `kubernetes-helm` to `kubernetes-helm3` for compatibility

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/83219)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83219
base-commit: 26f39e533d9a2c4848907a59d559458828157112
