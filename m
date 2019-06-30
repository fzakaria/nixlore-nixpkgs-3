From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] consul: 1.4.2 -> 1.4.4 -> 1.5.2
Date: Sun, 30 Jun 2019 15:11:04 +0000
Message-ID: <63954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63954
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/nh2/nixpkgs/pull/new/consul-1.5.2

As per changelog also fixes security bugs in dependencies:

* [CVE-2019-9900](https://github.com/NixOS/nixpkgs/pull/63954)
* [CVE-2019-9901](https://nvd.nist.gov/vuln/detail/CVE-2019-9901)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - tested on my staging cluster
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've  put in 2 upgrade commits:

* one that upgrades to 1.4.4 (so we can cherry-pick that on 19.03)
* one that upgrades to 1.5.2

CC co-maintainers @vdemeester  @pradeepchhetri

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63954
base-commit: e295fd81370929a4268e94ba95d86f3f296d610c
