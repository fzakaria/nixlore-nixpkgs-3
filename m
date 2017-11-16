From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk2-x11 does not look in XDG_DATA_DIRS for icon themes
Date: Thu, 16 Nov 2017 07:53:10 +0000
Message-ID: <31731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31731
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For themes (not icon themes), `pkgs/development/libraries/gtk+/2.x.nix` has a patch `gtk2-theme-paths.patch` to look for them in `XDG_DATA_DIRS`, so that gtk2 themes can be used without any extra environment variables.

Icon themes however does not work consistently, it requires an extra environment variable of `GTK_DATA_PREFIX` to work. I expect theme and icon theme to work consistently.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31731
