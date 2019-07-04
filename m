From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] keybase{,-gui}: 4.0.0 -> 4.1.0
Date: Thu, 04 Jul 2019 01:36:52 +0000
Message-ID: <64275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64275
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change
resolves #64248

did a nix-review on NixOS, these are leaf packages.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

$ nix path-info -Sh ./result
/nix/store/l3m6xv4wkiqdh56zsn13a9ya9ypdm44r-keybase-gui-4.0.0    460.1M
$ nix path-info -Sh ./result
/nix/store/vl37mvjm10sl29w4i8yyrhl6hj5jzxgs-keybase-gui-4.1.0    460.5M

$ nix path-info -Sh ./result-bin
/nix/store/zrfhyqs442knixhfkg3vi8inicqg5v35-keybase-4.0.0-bin     91.0M
$ nix path-info -Sh ./result-bin
/nix/store/ic2861ldxj5q988lj5d044z4bcjfiz8m-keybase-4.1.0-bin     91.6M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64275
base-commit: c0a32366cbe6a5467ebf5ecd98de6e21c9867ee7
