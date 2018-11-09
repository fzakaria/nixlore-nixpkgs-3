From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opensmtpd-extras: 5.7.1 -> 6.4.0
Date: Fri, 09 Nov 2018 13:43:39 +0000
Message-ID: <50022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50022
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use `enable*` flags instead of the impossible-to-discover trick of
setting to `null` the dependencies.

Note: I don't use these myself, so only checked that the binaries didn't fail due to linker issues: they still failed due to not being run in their expected environment / with expected flags, but I don't have a configuration using it and AFAIK we don't have any test that tests those.

Also adding myself as maintainer as I'm following OpenSMTPD closely anyway, so might as well keep OpenSMTPD-extras up-to-date and help people who have issues with it :)

cc @gebner

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50022
base-commit: 4bdf7338fd6d99480975335ae75643ec201311e2
