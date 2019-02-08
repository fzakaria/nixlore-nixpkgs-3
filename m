From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] trilium: fix missing GSettings schemas
Date: Fri, 08 Feb 2019 14:59:26 +0000
Message-ID: <55449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55449
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When launching Trilium via the .desktop file, such as by using `rofi`, a segfault occurs when attempting to add an image. To be more specific, when Trilium attempts to create a file chooser, it segfaults with the error:  *No GSettings schemas are installed on the system*

This error does not occur when Trilium is launched from a terminal, such as `termite`.

This change adds the GNOME and GTK gsettings schemas to the XDG_DATA_DIRS to avoid the aforementioned segfault.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - ~[ ] macOS~
   - [X] other Linux distributions (though .desktop file doesn't apply to other distros)
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
BEFORE:        613792592
AFTER:        618009088
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55449
base-commit: aefd5cf8e651ca5720db72a78150753121967460
