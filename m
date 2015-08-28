From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xrdb: Use mcpp as the preprocessor (fixes #9480)
Date: Fri, 28 Aug 2015 22:16:12 +0000
Message-ID: <9501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9501
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, xrdb uses GCC as the preprocessor at runtime for X resource files.
However, gcc is a large dependency, so replace it with mcpp, a much smaller
preprocessor (currently under a megabyte on i686).

Arch Linux already does this as well, so this should be relatively safe:
https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/xorg-xrdb

I tested this by copying https://github.com/solarized/xresources/blob/master/Xresources.dark as `~/.Xresources` and lauching a xterm, which came up with the dark theme as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9501
base-commit: ab37ad22f7e0881aa3ae16f64d54d505b429dc34
