From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libreswan: 3.18 -> 3.29, addressing CVE-2019-12312 & CVE-2019-10155
Date: Sun, 08 Dec 2019 00:21:16 +0000
Message-ID: <75186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75186
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2019-10155
https://nvd.nist.gov/vuln/detail/CVE-2019-12312

This is targeted at staging because of the huge rebuild - however, that rebuild is all due to the small change made to `unbound` required to persuade it to install its libevent-support headers. I haven't tried a full rebuild of these as the addition of this header to the output shouldn't really affect other packages not looking for it. Famous last words. `libreswan` itself has no reverse dependencies.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @afranchuk I am not a user of this package so would appreciate some help in testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75186
base-commit: 9e5214278db5a7dfbac820109a7e4df8a1cf5183
