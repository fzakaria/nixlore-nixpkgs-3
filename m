From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos/system-config-printer: init
Date: Tue, 27 Aug 2019 20:08:10 +0000
Message-ID: <67585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67585
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I noticed that `system-config-printer` had a systemd service and udev rules that probably need to be added for appropriate function. ~I haven't switched gnome3 to use it yet because it would cause conflicts with other work.~(merged)

~Currently haven't tested this with a printer.~
I've tested printing in GNOME 3 and Pantheon.

###### Release note
![Screenshot from 2019-08-27 16 12 44](https://user-images.githubusercontent.com/28888242/63804619-94248c80-c8e5-11e9-87a4-aa38acf7f21d.png)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

cc @matthewbauer (cups maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67585
base-commit: 22c50545f2cb424eeedea541597b6dedf9b2f3e4
