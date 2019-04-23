From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gitlab-runner: 11.8.0 -> 11.9.2 (release branch)
Date: Tue, 23 Apr 2019 08:40:12 +0000
Message-ID: <60078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60078
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

GitLab 11.10-rc has recently been deployed to gitlab.com and it breaks `gitlab-runner < 11.9`. This PR cherry-picks commits from `master` that upgrade `gitlab-runner`.

More details:

* https://gitlab.com/gitlab-org/gitlab-ee/issues/11122#why-this-happens
* They have temporarily disabled this feature after runners started failing, but they re-enabled it yesterday, so now runners < 11.9 are failing again.

Keywords: “Your runner is outdated, please upgrade your runner”, “detached”.

@bachp @zimbatm

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60078
base-commit: 19cb786b9aa975360a5b8d49d146f14cf11c450a
