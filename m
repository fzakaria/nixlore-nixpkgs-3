From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Smokegen patch fix
Date: Wed, 31 Jul 2013 19:35:47 +0000
Message-ID: <796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/796
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using 

+# add the automatically determined parts of the RPATH
+# which point to directories outside the build tree to the install RPATH
+SET(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)

makes smokegen work after installation. previously smokegen was working in nix-shell but not after installation. now it does ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/796
base-commit: dc183167cbe45cf0af8f7f05d34102454858bf8d
