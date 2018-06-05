From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] grub: Support when boot.loader.grub.font is null
Date: Tue, 05 Jun 2018 14:42:58 +0000
Message-ID: <41486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41486
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In order for the grub interface to function properly on the serial console provided by some ARM/aarch64 hardware, the background image and font functionality of Grub must not be used.

The grub module's font type supports being nullable, however the code utilizing the font variable did not accept the null option.

The first commit should be backported, fixing the null option. This will mean that a server where the font has always been null, no font will be loaded.

The second commit would be nice to backport, but I would understand if there is hesitation. This commit would fix systems where a font has been copied in to place, but is no longer desirable after setting font to null.

This behavior is modeled after how the background image is handled. Ideally we would also _remove_ the font / background image, but I'm not sure that should be in scope for this fix.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41486
base-commit: bd0058453a058c07db3b15b7def1d4339aaca848
