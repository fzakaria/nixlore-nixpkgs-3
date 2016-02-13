From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for *.dmg archives on OS X
Date: Sat, 13 Feb 2016 14:39:17 +0000
Message-ID: <12969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12969
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GUI-based applications on OS X are usually delivered as apple disk files (dmg). For example see [the OS X version of sublime text](https://www.sublimetext.com/3). It would be awesome to add support for these archives to nix's default `unpackPhase`. This way creating packages for OS X applications is way easier.

There is only one issue with adding support for dmg archives: dmg files are technically not archives. They are more like iso files. So we cannot unpack a dmg file, we have to it using `/usr/bin/hdiutil mount x.dmg`, then have to copy the content of the mounted disk and finally unmount the image again. This is not very clean, but this is the usual process of installing applications on OS X.

If nothing speaks against this feature I'd be happy to contribute this :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12969
