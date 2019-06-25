From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mysql: drop support for deprecated package & module option
Date: Tue, 25 Jun 2019 21:17:36 +0000
Message-ID: <63786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63786
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- According to https://en.wikipedia.org/wiki/MySQL#Release_history MySQL 5.5 is past end of life so we shouldn't ship it anymore.
- The `services.mysql.rootPassword` option was never a good idea as it stores a password in the nix store. I'm straight up removing the option, as opposed to marking as deprecated, because this option completely breaks `services.mysql.ensureUsers` and `services.mysql.ensureDatabases`, which *many* NixOS services use now.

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
- [x] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

ping @Izorkin @dasJ @dermetfan @thefloweringash @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63786
base-commit: 880bc93fc0ad44ea5b973e532c338afeb70d2a71
