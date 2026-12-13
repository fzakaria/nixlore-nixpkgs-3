From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Sun, 13 Dec 2026 16:28:14 +0000
Message-ID: <601889.c7675947786@nixpkgs.nixlore.dev>
In-Reply-To: <601889@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889#issuecomment-7675947786
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213162814.yDEYb1VYTnzzXI5AwwOnCoXnandcBju9IKPjf-pNyJQ@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601889`
Commit: `7d7c9cb742462060baaddfb42029941078b6e043`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- syncthingtray-minimal
- syncthingtray

  ✅ 5 packages built:

- kdePackages.qtutilities (qt6Packages.qtutilities)
- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- libsForQt5.qtutilities
- libsForQt5.qtforkawesome
- tageditor

---

syncthingtray-minimal
<pre>  syncthingwidgets/CMakeLists.txt:377 (qt_add_qml_module)

-- Built-in web view has been disabled.
-- Linking syncthingwidgets against Qt module Qt6::Network.
-- Linking syncthingwidgets against Qt module Qt6::Concurrent.
-- Linking syncthingwidgets against Qt module Qt6::Gui.
-- Linking syncthingwidgets against Qt module Qt6::Widgets.
-- Linking syncthingwidgets against Qt module Qt6::Qml.
-- Linking syncthingwidgets against Qt module Qt6::Quick.
-- Linking syncthingwidgets against Qt module Qt6::Svg.
CMake Error at /nix/store/p36r10rqn4y608qksd0029nhk6hl0xf5-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtLinkage.cmake:86 (message):
  The CMake module Qt6QuickControls2macOS does not provide the target
  Qt6::QuickControls2macOS.
Call Stack (most recent call first):
  /nix/store/p36r10rqn4y608qksd0029nhk6hl0xf5-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtConfig.cmake:78 (use_qt_module)
  syncthingwidgets/CMakeLists.txt:434 (include)

-- Configuring incomplete, errors occurred!</pre>

syncthingtray
<pre>
-- Using Qt WebEngine as web view provider.
-- Using template for webviewdefs.h.in from QT_UTILITIES installation.
-- Using template for webviewincludes.h.in from QT_UTILITIES installation.
-- Linking syncthingwidgets against Qt module Qt6::Network.
-- Linking syncthingwidgets against Qt module Qt6::Concurrent.
-- Linking syncthingwidgets against Qt module Qt6::Gui.
-- Linking syncthingwidgets against Qt module Qt6::Widgets.
-- Linking syncthingwidgets against Qt module Qt6::Qml.
-- Linking syncthingwidgets against Qt module Qt6::Quick.
-- Linking syncthingwidgets against Qt module Qt6::Svg.
CMake Error at /nix/store/p36r10rqn4y608qksd0029nhk6hl0xf5-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtLinkage.cmake:86 (message):
  The CMake module Qt6QuickControls2macOS does not provide the target
  Qt6::QuickControls2macOS.
Call Stack (most recent call first):
  /nix/store/p36r10rqn4y608qksd0029nhk6hl0xf5-qtutilities-6.24.0/share/qtutilities/cmake/modules/QtConfig.cmake:78 (use_qt_module)
  syncthingwidgets/CMakeLists.txt:434 (include)

-- Configuring incomplete, errors occurred!</pre>
