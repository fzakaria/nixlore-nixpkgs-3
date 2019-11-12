From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] canon-cups-ufr2: 2.90 -> 3.70
Date: Tue, 12 Nov 2019 20:10:30 +0000
Message-ID: <73307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73307
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
My Canon MF240 was not supported by the current version of the `canon-cups-ufr2` driver.
Closes #55447

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Note
I based this update on changes to the rpm `.spec` file bundled with the source. I'm not super familiar with autotools so this update may not be complete.
The driver works with my Canon MF240, but needs testing with other printers before merging.

@cptMikky if you still have the canon printer for testing this, that would be great

Also 5.00 is now available, but this is a step in the right direction

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73307
base-commit: e89b21504f3e61e535229afa0b121defb52d2a50
