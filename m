From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lutris: add hicolor theme
Date: Tue, 04 Jun 2019 18:30:39 +0000
Message-ID: <62674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62674
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upon start of the application, you get greeted with:
```
(.lutris-0.5.2.1-wrapped:18904): Gtk-WARNING **: 11:21:17.422: Could not find the icon 'lutris'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases
```
This is to remove the warning and help with some of the icons.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
before:
```
$ nix path-info -S /nix/store/jrn1fjjaxfg6ksj28irgjjdmssn6xviz-lutris
/nix/store/jrn1fjjaxfg6ksj28irgjjdmssn6xviz-lutris       6312348432
```
after:
```
$ nix path-info -S ./result
/nix/store/n7ns10bscarg5nlsxvdfy9nwwm8nvdsb-lutris       6312477224
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62674
base-commit: f29b88df44e70c17c6367ef898e1abd977f535d1
