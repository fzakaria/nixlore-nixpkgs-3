From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Libsystem: generate symbol lists as intersection of the lists for the supported macOS versions
Date: Fri, 03 Mar 2017 05:40:37 +0000
Message-ID: <23432.patch.6e6d37f54d2a@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432/commits/6e6d37f54d2a081ffb63c3b6568d2093d64d6395
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Libsystem/gen_symb_lists.sh               |    6 -
 .../symbols/10.10.5/system_c_symbols_i386     | 1383 ++++++++++++++++
 .../symbols/10.10.5/system_c_symbols_x86_64   | 1305 +++++++++++++++
 .../10.10.5/system_kernel_symbols_i386        | 1092 +++++++++++++
 .../10.10.5/system_kernel_symbols_x86_64      | 1024 ++++++++++++
 .../symbols/10.11.6/system_c_symbols_i386     | 1381 ++++++++++++++++
 .../symbols/10.11.6/system_c_symbols_x86_64   | 1303 +++++++++++++++
 .../10.11.6/system_kernel_symbols_i386        | 1137 +++++++++++++
 .../10.11.6/system_kernel_symbols_x86_64      | 1069 +++++++++++++
 .../symbols/10.12.6/system_c_symbols_i386     | 1409 ++++++++++++++++
 .../symbols/10.12.6/system_c_symbols_x86_64   | 1331 ++++++++++++++++
 .../10.12.6/system_kernel_symbols_i386        | 1247 +++++++++++++++
 .../10.12.6/system_kernel_symbols_x86_64      | 1179 ++++++++++++++
 .../symbols/10.13.2/system_c_symbols_i386     | 1419 +++++++++++++++++
 .../symbols/10.13.2/system_c_symbols_x86_64   | 1341 ++++++++++++++++
 .../10.13.2/system_kernel_symbols_i386        | 1332 ++++++++++++++++
 .../10.13.2/system_kernel_symbols_x86_64      | 1264 +++++++++++++++
 .../Libsystem/symbols/gen_common_symbols.sh   |   17 +
 .../Libsystem/symbols/gen_symbol_lists.sh     |   16 +
 .../symbols/system_kernel_symbols_i386        |   20 -
 .../symbols/system_kernel_symbols_x86_64      |    5 -
 21 files changed, 20249 insertions(+), 31 deletions(-)
 delete mode 100755 pkgs/os-specific/darwin/apple-source-releases/Libsystem/gen_symb_lists.sh
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_c_symbols_i386
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_c_symbols_x86_64
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_kernel_symbols_i386
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_kernel_symbols_x86_64
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_c_symbols_i386
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_c_symbols_x86_64
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_kernel_symbols_i386
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_kernel_symbols_x86_64
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_c_symbols_i386
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_c_symbols_x86_64
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_kernel_symbols_i386
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_kernel_symbols_x86_64
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_c_symbols_i386
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_c_symbols_x86_64
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_kernel_symbols_i386
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_kernel_symbols_x86_64
 create mode 100755 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_common_symbols.sh
 create mode 100755 pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_symbol_lists.sh

[nixlore: this patch is 341445 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/gen_symb_lists.sh b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/gen_symb_lists.sh
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_c_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_c_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_c_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_c_symbols_x86_64
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_kernel_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_kernel_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.10.5/system_kernel_symbols_x86_64
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_c_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_c_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_c_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_c_symbols_x86_64
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_kernel_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_kernel_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.11.6/system_kernel_symbols_x86_64
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_c_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_c_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_c_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_c_symbols_x86_64
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_kernel_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_kernel_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.12.6/system_kernel_symbols_x86_64
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_c_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_c_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_c_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_c_symbols_x86_64
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_kernel_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_kernel_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/10.13.2/system_kernel_symbols_x86_64
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_common_symbols.sh b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_common_symbols.sh
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_symbol_lists.sh b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/gen_symbol_lists.sh
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_i386 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_i386
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_x86_64 b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/symbols/system_kernel_symbols_x86_64

The whole patch: https://github.com/NixOS/nixpkgs/commit/6e6d37f54d2a081ffb63c3b6568d2093d64d6395.patch
