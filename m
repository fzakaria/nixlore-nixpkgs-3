From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix obex-data-server so it builds
Date: Wed, 19 Feb 2014 13:53:44 +0000
Message-ID: <1787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1787
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a slightly hacky fix to obex-data-server, which deals with the following issues:
1. openobex has its pkg-config file in lib64/pkgconfig; nix's pkgconfig setup only searches lib/pkgconfig. This could also be fixed in pkgs/development/tools/misc/pkgconfig/setup-hook.sh, so it would apply for all packages.
2. dbus_glib's pkg-config file has a Requirement onto dbus-1, which should be satisfied by the pkg-config in dbus-libs; the dbus-daemon package also has a pkg-config called dbus1, which will often end up in /run/current-system which is at the front of $PKG_CONFIG_PATH. This breaks the compile because the includes provided by dbus-daemon are not sufficient. This is fixed by wangling the dbus_libs pkgconfig onto the front of $PKG_CONFIG_PATH
3. the downloaded version of obex-data-server doesn't build against the suggested openobex anyway; the included patch fixes it so that it does. I yanked the patch from [here](http://www.linuxfromscratch.org/blfs/view/svn/general/obex-data-server.html)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1787
base-commit: 4a91cfd32b44fede17f135b47ff0f035652f203e
