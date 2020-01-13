From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtk3: 3.24.12 -> 3.24.13
Date: Mon, 13 Jan 2020 14:26:50 +0000
Message-ID: <77621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77621
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This one slipped through the cracks for some reason.

[News](https://gitlab.gnome.org/GNOME/gtk/blob/3.24.13/NEWS) in 3.24.13:
* listbox: Fix header row reuse

* wayland: Fix handling of tablets

* theme:
  - Adwaita: Fix menu rounding
  - Adwaita: Various improvements for the Emoji chooser
  - Adwaita: Refresh check and radio buttons
  - HighContrast: Fix entry colors

* input:
  - Properly handle bubbling of scroll events
  - Handle modifier key events properly
  - Run key controllers in the bubble phase
  - Do not use VIQR for Vietnamese by default

* statusicons: Render sharply on hi-dpi

* wayland: Fix handling of selection ownership

* win32:
  - Set WS_BORDER for fullscreen GL windows if requested
  - Fix clipboard handling

* quartz:
  - Handle titlebar events properly
  - Handle page up/down key events properly

* broadway: Fix (lack of) clipboard handling

* Translation updates:
 Catalan
 Chinese (Taiwan)
 Croatian
 Danish
 French
 German
 Hungarian
 Indonesian
 Russian
 Swedish

###### Things done

Built on top of master.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77621
base-commit: c6fed21306ce08b9686945f18b9c8ec937631704
