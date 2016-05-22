From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update paper-gtk-theme and add paper-icon-theme
Date: Sun, 22 May 2016 13:50:04 +0000
Message-ID: <15619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15619
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
###### Comments
- Move `paper-gtk-theme` from the subdirectory `gtk3` to its parent directory, because Paper is a theme that supports not only Gtk+-3, but also Gtk+-2, GNOME, Unity, Xfce and others.
- Update `paper-gtk-theme` to a more recent revision.
- Add dependency on `gtk_engines`.
- Use `make` to install.
- Add related package `paper-icon-theme`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15619
base-commit: f820c78f372bad4edc851389b81027fef70b3d96
