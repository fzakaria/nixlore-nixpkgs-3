From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] nixos/libinput: apply options to all device types
Date: Tue, 19 Nov 2019 22:47:57 +0000
Message-ID: <73785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73785
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Without this change any special config used for libinput like `accelSpeed` won't apply to mice because it isn't a touchpad.

This could possibly change the user experience for someone, like if they came to rely on the bug.
An example situation would be:
* have `services.xserver.libinput.accelSpeed` in config
* not notice it doesn't apply to your device that isn't a touchpad (mouse)
* update on 19.09 and suddenly the acceleration of your mouse is different.

It's generally not good to make a change like that, but it would be nice to be able to actually configure your mouse with libinput...

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
@NixOS/backports (and myself apparently)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73785
base-commit: 08e503bac6decf9a3e01b79ab1f9788bf76380b1
