From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome2.gtksourceview: fix build on Darwin
Date: Sun, 25 Mar 2018 16:54:53 +0000
Message-ID: <37775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37775
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build failure on darwin:
```
  CCLD     libgtksourceview-2.0.la
Undefined symbols for architecture x86_64:
  "_libintl_bind_textdomain_codeset", referenced from:
      __gtksourceview_gettext in gtksourceview-i18n.o
  "_libintl_bindtextdomain", referenced from:
      __gtksourceview_gettext in gtksourceview-i18n.o
  "_libintl_dgettext", referenced from:
      __gtksourceview_dgettext in gtksourceview-i18n.o
ld: symbol(s) not found for architecture x86_64
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37775
base-commit: e124e203e5dd416b75a7e367147ff2414a840991
