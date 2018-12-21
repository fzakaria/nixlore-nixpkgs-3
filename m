From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.uritemplate_py: remove
Date: Fri, 21 Dec 2018 19:59:36 +0000
Message-ID: <52641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52641
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`uritemplate.py` was renamed to `uritemplate` upstream, but we ended up with separate packages in nixpkgs. The [homepage](https://github.com/uri-templates/uritemplate-py) for `uritemplate_py` is now archived. The only user of the package that I can find was `github3_py`, which [recently switched to `uritemplate`](https://github.com/NixOS/nixpkgs/commit/c631b307a025cd3300703a1088f0bd13ef2e2c73#diff-151aaaa0a50bb64218616834ee40675a). We could add an alias, but I doubt there are any users outside of nixpkgs.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52641
base-commit: 435ba2ba3ae8d5e5e967f84c7f228fa4927de319
