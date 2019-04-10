From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Backport prometheus2 to release-19.03
Date: Wed, 10 Apr 2019 12:16:22 +0000
Message-ID: <59262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59262
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I would like to use Prometheus-2 on the upcoming 19.03 release. @jbgi also [expressed](https://github.com/NixOS/nixpkgs/pull/58255#issuecomment-481160092) a desire for this.

This backports PRs https://github.com/NixOS/nixpkgs/pull/58255, https://github.com/NixOS/nixpkgs/pull/59175 and https://github.com/NixOS/nixpkgs/pull/59182 to `release-19.03`.

It also includes a note about this in the 19.03 release notes.

@samueldr @lheckemann this mainly involves the addition of the new `services.prometheus2` module. However, there's one minor backwards incompatibility: the option `services.prometheus.dataDir` is now required to have `/var/lib/` as a prefix. Note that it defaulted and still defaults to `/var/lib/prometheus`. This is also documented in the 19.03 release notes. I think it's safe to merge.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59262
base-commit: 70cff41febf8d27cb55eb11f5e7d54af2a3357db
