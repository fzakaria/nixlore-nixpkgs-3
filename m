From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request / Help building: evolution-ews
Date: Thu, 22 Aug 2019 18:42:17 +0000
Message-ID: <67281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67281
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Microsoft Exchange server support for Evolution

**Metadata**

* homepage URL: https://wiki.gnome.org/Apps/Evolution
* source URL: https://gitlab.gnome.org/GNOME/evolution-ews.git
* license: lgpl
* platforms: linux

I've begun the process here: https://github.com/sgillespie/nixpkgs/commit/05c592e84e9a8ebe5376569e41b1e59590a70673. Unfortunately this doesn't build because it's trying to update evolution-data-server, and I'm not smart enough to get past it.

```
-- Installing: /nix/store/r1jiqcmdjmzai3zm8hkvw8xsmx8jl32a-evolution-data-server-3.32.4/lib/evolution-data-server/addressbook-backends/libebookbackendews.so
CMake Error at src/addressbook/cmake_install.cmake:55 (file):
  file INSTALL cannot copy file
  "/build/evolution-ews-3.32.2/build/src/addressbook/libebookbackendews.so"
  to
  "/nix/store/r1jiqcmdjmzai3zm8hkvw8xsmx8jl32a-evolution-data-server-3.32.4/lib/evolution-data-server/addressbook-backends/libebookbackendews.so".
Call Stack (most recent call first):
  src/cmake_install.cmake:42 (include)
  cmake_install.cmake:55 (include)


FAILED: CMakeFiles/install.util
cd /build/evolution-ews-3.32.2/build && /nix/store/rlp98mmbvp008720p25k73w2khzs9rzn-cmake-3.14.5/bin/cmake -P cmake_install.cmake
ninja: build stopped: subcommand failed.
builder for '/nix/store/dhnhdfbhvzqzwpfiw62nyizsp77ab224-evolution-ews-3.32.2.drv' failed with exit code 1
error: build of '/nix/store/dhnhdfbhvzqzwpfiw62nyizsp77ab224-evolution-ews-3.32.2.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67281
