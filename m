From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS closure size increase
Date: Sat, 25 Jul 2015 20:35:05 +0000
Message-ID: <8990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8990
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure size of my KDE4-based configuration has increased significantly between 14.12 and 15.07 (6ad8fab), from 3.2 GB to 4.1 GB.

Some causes:
- OpenJDK is now pulled in by libbluray.
- Mysql has been replaced by mariadb, which is much larger.
- `firmware-linux-nonfree` has exploded from 34 MB to 106 MB.
- Samba has grown by 20 MB.
- `mesa-noglu` has a runtime dependency on llvm.
- libdmtx (whatever that is) now pulls in imagemagick and graphviz.
- Emacs and librsvg now depends on GTK+ 3, causing the system closure to contain 2 versions of GTK+.
- Heimdal pulls in flex.
- Libtool pulls in gnum4.

Non-regressions: the system closure contains linux-dev and 2 versions of ffmpeg.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8990
