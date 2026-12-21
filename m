From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gdk-pixbuf: Switch to glycin
Date: Mon, 21 Dec 2026 04:27:52 +0000
Message-ID: <605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605335
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221042752.eMB0S7jbfPfefRDC2vFo47WkSLSMS-pTdyravnFoYHE@z>

Long awaited switch to sandboxed image loaders.

## Unresolved questions

- [ ] Should we add `glycin-loaders` to `wrapGAppsHook`?
- [ ] What to do on Mac? Perhaps we need to use the legacy loaders for now?
- [ ] What to do on `pkgsStatic`?
- [ ] Removes qtif (QuickTime Image Format)
- [ ] Removes icns: https://gitlab.gnome.org/GNOME/glycin/-/work_items/300
- [ ] librsvg depends on
- [ ] [`gdk_pixbuf_new_from_xpm_data`](https://docs.gtk.org/gdk-pixbuf/ctor.Pixbuf.new_from_xpm_data.html) will return an error at runtime
  - AFAICS, [according to GitHub code search](https://github.com/search?utf8=%E2%9C%93&q=gdk_pixbuf_new_from_xpm_data&type=Code&p=1), it is only used by four projects packaged in Nixpkgs:
    - `emacs` – https://github.com/emacs-mirror/emacs/blame/41b89a5c318b830e098e80776791b31c7c423b16/src/pgtkfns.c#L783
    - `pix` – https://github.com/linuxmint/pix/blob/e6ea14862a7cd5ea63d18036ea0264483156439b/pix/gtk-utils.c#L557 never called
    - `claws-mail` https://github.com/eworm-de/claws-mail/blob/d7468ebb8ee2cc6ccce75f24e35a12784c80eeef/src/stock_pixmap.c#L748 [supports XPM icon sets](https://www.claws-mail.org/themes.php)
    - `nabi` https://github.com/libhangul/nabi/blob/0fdc430cecba6fc2e66f69e10d06cf4228b97a24/src/ui.c#L1304
    - fsv https://github.com/jabl/fsv/blob/2465b055b18ac48e76b5046a8b74a81c892d1524/src/dirtree.c#L176

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605335
base-commit: 112f87b4e607d00c1e93b6119e8fc84ff4abc9a8
