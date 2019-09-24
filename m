From: "mtetreault" <mtetreault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] breeze-plymouth: allow usage of custom logo
Date: Tue, 24 Sep 2019 14:10:35 +0000
Message-ID: <69357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69357
X-GitHub-Login: mtetreault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Default plymouth theme was changed to breeze by: michaelpj@96da47ddfb44c352b8e3fc1155ba37373a607537.

IMHO this new default look way nicer than the "fade-in" theme. However, this modification breaks the logo option from the plymouth package.

Breeze-Plymouth have been modified to accept more customization throught overridde. 

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via plasma5.nix NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @michaelpj @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69357
base-commit: 39049dbd37fbdc6183526fcda16fc00e0c7423fb
