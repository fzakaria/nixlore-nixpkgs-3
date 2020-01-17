From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cbatticon: wrapGAppsHook to fix icon issue in service
Date: Fri, 17 Jan 2020 03:20:50 +0000
Message-ID: <77856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77856
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Motivation is "to fix icon issue in service" :).

Thanks to folks on home-manager issue 988 for sorting this out!

https://github.com/rycee/home-manager/issues/988#issuecomment-574821239
(thread for the issue this fixes, where this was suggested)

Works for me after this fix, too :).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Anyone worried about this possibly making this lightweight app too
heavy?

Can make it optional but wasn't sure that was worth the complexity
(for example, if no one would ever choose to not wrap it :)).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77856
base-commit: 2628f20267d0c917772abc4c0a7c35788a740b31
