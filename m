From: "waynr" <waynr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add dnscrypt-proxy2 package.
Date: Sun, 08 Jul 2018 16:46:30 +0000
Message-ID: <43227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43227
X-GitHub-Login: waynr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am adding a new package instead of simply bumping the version of the old one for two reasons:

* The 1.x series of dnscrypt-proxy is written in C whereas the 2.x series is written in golang
* 2.x has different configuration conventions than 1.x; replacing the existing dnscrypt-proxy package with a backwards incompatible version would eventually break someone's preferred encrypted DNS setup.

I was reading some blog posts about encrypted DNS which recommended the 2.x series of dnscrypt rather than the 1.x. I also wanted an excuse to make my first contribution to this repository.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43227
base-commit: 631dd7a4e974547b9ff483401e5256fa5aa3797e
