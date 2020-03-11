From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMAKE_INSTALL_DOCDIR set incorrectly without multiple outputs
Date: Wed, 11 Mar 2020 06:39:37 +0000
Message-ID: <82304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82304
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake’s [`GNUInstallDirs`](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html) module expects `CMAKE_INSTALL_DOCDIR` variable to contain the project name.

The issue is that `$shareDocName` used by the setup hook

https://github.com/NixOS/nixpkgs/blob/6bba9428d999c29832108622ef24efccc7f28632/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L80

is only defined when using multiple outputs:

https://github.com/NixOS/nixpkgs/blob/6bba9428d999c29832108622ef24efccc7f28632/pkgs/build-support/setup-hooks/multiple-outputs.sh#L55-L67

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82304
