From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/cfssl: module improvements
Date: Sun, 15 Sep 2019 10:58:40 +0000
Message-ID: <68834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68834
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm working on kubernetes module refactoring (TODO: pull request link here) that had a lot of logic inside kubernetes that would be much better fit to be directly inside cfssl module.

###### Things done

- support for initializing of API werbserver TLS cert and key with
  provided csr
- support for initializing of CA with user provided csr
- explicit cfssl configuration reusable by other nixos modules
- support for auto generating of cfssl auth keys
- improved and simplified tests, testing authentication using cfssl with auth
  key

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notes

This pull request depends on https://github.com/NixOS/nixpkgs/pull/68833 (which is also included in this pull request), which should be merged first.

I also have not tested this module with current kubernetes nixos module, but i have plans for new nixos module to get merged.

###### Notify maintainers

cc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68834
base-commit: fa76f1f11c7021e16a57d8f4d9be2659d9345afe
