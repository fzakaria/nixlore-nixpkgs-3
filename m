From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: Fix AArch64 build
Date: Thu, 27 Feb 2020 21:36:48 +0000
Message-ID: <81211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removed patch doesn't apply anymore.

See the mozilla phabricator link for the added patch.

###### Motivation for this change

Make firefox build on aarch64.

The upgrade seemingly wasn't looked at all for aarch64.

 * https://hydra.nixos.org/build/113412340

On current unstable a patch simply doesn't apply.

Though, on 19.09, that same patch seemingly applies????

 * https://hydra.nixos.org/build/113103918

The added patch fixes the compilation issue in 19.09, which also happens on unstable once the patch is removed.

This will need a backport to 19.09 and 20.03. (Which I can handle.) I do not know whether the removed patch needs to be kept for 19.09 or 20.03.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81211
base-commit: 63ed2bf3c3c39b90af4398a1f047de3bcc27e176
