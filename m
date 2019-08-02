From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitwarden: init at 1.15.2
Date: Fri, 02 Aug 2019 04:57:21 +0000
Message-ID: <65764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65764
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Started using bitwarden and it's really nice so I thought I'd add the GUI (someone else asked for it already as well https://github.com/NixOS/nixpkgs/issues/51212 )

EDIT for posterity: this was fixed by packaging it differently (it does it when run with electron binary)

~~There's a weird thing that happens and I'm not sure if it's something I did or intentional on the developers part (I'm not sure I've done the expression right anyway) in that it launches the app with the devtools panel open. F12 and it goes away or close it. *shrug* If someone knows a better way to package electron apps I'd be glad for suggestions. Other than that it seems to work fine.~~

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65764
base-commit: 55aa81a5c5d4d2d342bef8c25fd08a337027c76f
