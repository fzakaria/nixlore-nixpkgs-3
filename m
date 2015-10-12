From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hard-coded /usr, /etc, etc. paths in Zotero
Date: Mon, 12 Oct 2015 14:58:08 +0000
Message-ID: <10355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10355
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zotero (`nix-shell -p zotero`) seems to have a few issues, at least in my Xmonad-based system (not sure if it works in KDE, Gnome, etc.)

Problems include:
- All attempts at importing seem to fail with "The selected file is not in a supported format" (eg. for BibTeX and PDF, from files and from the clipboard)
- Choosing "Export item", the "Format" drop-down box is empty (ie. doesn't provide any options)
- Many buttons/actions in Zotero try to open a browser, but they fail (with a message like `** (zotero:2956): WARNING **: Could not launch default application for URI: Operation not supported`

At least some of these seem to be caused by hard-coded paths. For example, in about:config (Tools->Preferences->Advanced->open about:config) the following options have hard-coded values which don't exist in NixOS:
- `helpers.global_mime_types_file` = `/etc/mime.types`
- `extensions.zotero.fallbackLauncher.unix` = `/usr/bin/xdg-open`

Setting the latter to a real `xdg-open` path (eg. `/run/current-system/sw/bin/xdg-open`) makes opening a browser work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10355
