From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] numix-gtk-theme: 2.5.1 -> 2016-05-19
Date: Fri, 20 May 2016 15:04:31 +0000
Message-ID: <15582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15582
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
###### Comments
- Moved `numix-gtk-theme` from the subdirectory `gtk3` to its parent directory, because Numix is a theme that supports not only Gtk+-3, but also Gtk+-2, GNOME, Unity, Xfce and Openbox.
- Numix packaging now depends on some tools, including `sass` which was not packaged yet.
- The current version of the package (`2.5.1`) is too old (Jan 20, 2015), considering that Gtk+-3 themes evolve too quickly. So an upgrade is important.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15582
base-commit: a6b6f6e049a48160258ffd4e949754153dd071e0
