From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i18n.consoleKeyMap: Accept string or path.
Date: Mon, 17 Feb 2014 19:51:11 +0000
Message-ID: <1767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1767
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`i18n.consoleKeyMap` maps to `KEYMAP=...` in `vconsole.conf` and `loadkeymap`
in stage1. Both of these accept paths to a keymap file in addition to
a string containing the name of the keymap.

With this commit, it's possible to use your own keymap via:

`i18n.consoleKeyMap = ./path/to/something.kmap`

which will be used in stage1 and all virtual terminals.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1767
base-commit: 09b23658069eee3f070aec5585938c968dc6e5dc
