From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lutris: add gtk3 and glib setup hooks
Date: Wed, 29 Apr 2020 02:35:34 +0000
Message-ID: <86281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/NixOS/nixpkgs/pull/78439#pullrequestreview-399928033

Also the glib-networking Gog fix was not working for @aanderse. Can you please check that this resolves it?

###### Things done
Added gtk3 and glib to `nativeBuildInputs` for their setup hooks.

gtk3 adds a variable which may be relevant to pixbuf
```
+export GDK_PIXBUF_MODULE_FILE='/nix/store/88v2qm0ivij7ynybzh8zfpz9ar3dkyjl-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
```
and glib adds paths for gsettings, I'm not sure how/if they are used
```
+export XDG_DATA_DIRS='/nix/store/78x2nyfhhili5ijd6l74z3flj63p92s0-gsettings-desktop-schemas-3.36.0/share/gsettings-schemas/gsettings-desktop-schemas-3.36.0:/nix/store/6yrlycwcnxlgg6bkhq4jvwmahyrj00id-gtk+3-3.24.17/share/gsettings-schemas/gtk+3-3.24.17'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
```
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86281
base-commit: f17f830897fcfc75914bd4a7d4ccd2cdd5485f81
