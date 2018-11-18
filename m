From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] Replace androidenv by new implementation
Date: Sun, 18 Nov 2018 14:45:48 +0000
Message-ID: <50596.patch.74750dc67d0b@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596/commits/74750dc67d0b51d7eb8976a3ffb52d047490ed90
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore                                    |    3 +-
 pkgs/development/mobile/androidenv/addon.xml  | 1614 ----------
 pkgs/development/mobile/androidenv/addons.nix |  321 --
 .../mobile/androidenv/androidndk.nix          |  120 -
 .../mobile/androidenv/androidndk_r8e.nix      |   88 -
 .../mobile/androidenv/androidsdk.nix          |  296 --
 .../mobile/androidenv/build-app.nix           |   47 +-
 .../mobile/androidenv/build-gradle-app.nix    |  108 -
 .../androidenv/build-tools-srcs-linux.nix     |  376 ---
 .../androidenv/build-tools-srcs-macosx.nix    |  376 ---
 .../mobile/androidenv/build-tools.nix         |   72 +-
 pkgs/development/mobile/androidenv/cmake.nix  |   10 +
 .../androidenv/compose-android-packages.nix   |  255 ++
 .../mobile/androidenv/convertaddons.xsl       |  128 +
 .../mobile/androidenv/convertpackages.xsl     |  116 +
 .../mobile/androidenv/convertsystemimages.xsl |   47 +
 .../development/mobile/androidenv/default.nix |  346 +-
 .../androidenv/deploy-androidpackage.nix      |   44 +
 .../mobile/androidenv/emulate-app.nix         |   93 +-
 .../mobile/androidenv/emulator.nix            |   20 +
 pkgs/development/mobile/androidenv/fetch.sh   |   14 -
 .../mobile/androidenv/generate-addons.sh      |    3 -
 .../mobile/androidenv/generate-addons.xsl     |   82 -
 .../mobile/androidenv/generate-platforms.sh   |    4 -
 .../mobile/androidenv/generate-platforms.xsl  |   54 -
 .../mobile/androidenv/generate-sources.sh     |    3 -
 .../mobile/androidenv/generate-sources.xsl    |   52 -
 .../mobile/androidenv/generate-sysimages.sh   |   26 -
 .../mobile/androidenv/generate-sysimages.xsl  |   20 -
 .../mobile/androidenv/generate-tools.sh       |    4 -
 .../mobile/androidenv/generate-tools.xsl      |   43 -
 .../development/mobile/androidenv/generate.sh |   16 +
 .../mobile/androidenv/generated/addons.nix    | 1145 +++++++
 .../mobile/androidenv/generated/packages.nix  | 1910 +++++++++++
 .../generated/system-images-android-tv.nix    |  157 +
 .../system-images-android-wear-cn.nix         |   67 +
 .../generated/system-images-android-wear.nix  |   97 +
 .../generated/system-images-android.nix       |  547 ++++
 .../generated/system-images-google_apis.nix   |  502 +++
 .../system-images-google_apis_playstore.nix   |   97 +
 pkgs/development/mobile/androidenv/lldb.nix   |   12 +
 .../make-standalone-toolchain_r10e.patch      |   13 -
 .../make-standalone-toolchain_r8e.patch       |   13 -
 .../make_standalone_toolchain.py_16b.patch    |  119 -
 .../make_standalone_toolchain.py_17c.patch    |  119 -
 .../mobile/androidenv/ndk-bundle/default.nix  |   50 +
 .../make_standalone_toolchain.py_18.patch     |   44 +
 .../mobile/androidenv/platform-tools.nix      |   56 +-
 .../mobile/androidenv/platforms-linux.nix     |  343 --
 .../mobile/androidenv/platforms-macosx.nix    |  343 --
 .../mobile/androidenv/querypackages.sh        |   27 +
 .../mobile/androidenv/repository-11.xml       | 2834 -----------------
 .../development/mobile/androidenv/sources.nix |  184 --
 .../mobile/androidenv/support-repository.nix  |   18 -
 .../development/mobile/androidenv/support.nix |   18 -
 .../development/mobile/androidenv/sys-img.xml | 1026 ------
 .../mobile/androidenv/sysimages.nix           |  305 --
 pkgs/development/mobile/androidenv/tools.nix  |   26 +
 .../mobile/androidenv/tools/25.nix            |   62 +
 .../mobile/androidenv/tools/26.nix            |   40 +
 pkgs/top-level/all-packages.nix               |    2 +-
 61 files changed, 5538 insertions(+), 9439 deletions(-)
 delete mode 100644 pkgs/development/mobile/androidenv/addon.xml
 delete mode 100644 pkgs/development/mobile/androidenv/addons.nix
 delete mode 100644 pkgs/development/mobile/androidenv/androidndk.nix
 delete mode 100644 pkgs/development/mobile/androidenv/androidndk_r8e.nix
 delete mode 100644 pkgs/development/mobile/androidenv/androidsdk.nix
 delete mode 100644 pkgs/development/mobile/androidenv/build-gradle-app.nix
 delete mode 100644 pkgs/development/mobile/androidenv/build-tools-srcs-linux.nix
 delete mode 100644 pkgs/development/mobile/androidenv/build-tools-srcs-macosx.nix
 create mode 100644 pkgs/development/mobile/androidenv/cmake.nix
 create mode 100644 pkgs/development/mobile/androidenv/compose-android-packages.nix
 create mode 100644 pkgs/development/mobile/androidenv/convertaddons.xsl
 create mode 100644 pkgs/development/mobile/androidenv/convertpackages.xsl
 create mode 100644 pkgs/development/mobile/androidenv/convertsystemimages.xsl
 create mode 100644 pkgs/development/mobile/androidenv/deploy-androidpackage.nix
 create mode 100644 pkgs/development/mobile/androidenv/emulator.nix
 delete mode 100755 pkgs/development/mobile/androidenv/fetch.sh
 delete mode 100755 pkgs/development/mobile/androidenv/generate-addons.sh
 delete mode 100644 pkgs/development/mobile/androidenv/generate-addons.xsl
 delete mode 100755 pkgs/development/mobile/androidenv/generate-platforms.sh
 delete mode 100644 pkgs/development/mobile/androidenv/generate-platforms.xsl
 delete mode 100755 pkgs/development/mobile/androidenv/generate-sources.sh
 delete mode 100644 pkgs/development/mobile/androidenv/generate-sources.xsl
 delete mode 100755 pkgs/development/mobile/androidenv/generate-sysimages.sh
 delete mode 100644 pkgs/development/mobile/androidenv/generate-sysimages.xsl
 delete mode 100755 pkgs/development/mobile/androidenv/generate-tools.sh
 delete mode 100644 pkgs/development/mobile/androidenv/generate-tools.xsl
 create mode 100644 pkgs/development/mobile/androidenv/generate.sh
 create mode 100644 pkgs/development/mobile/androidenv/generated/addons.nix
 create mode 100644 pkgs/development/mobile/androidenv/generated/packages.nix
 create mode 100644 pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix
 create mode 100644 pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix
 create mode 100644 pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix
 create mode 100644 pkgs/development/mobile/androidenv/generated/system-images-android.nix
 create mode 100644 pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
 create mode 100644 pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
 create mode 100644 pkgs/development/mobile/androidenv/lldb.nix
 delete mode 100644 pkgs/development/mobile/androidenv/make-standalone-toolchain_r10e.patch
 delete mode 100644 pkgs/development/mobile/androidenv/make-standalone-toolchain_r8e.patch
 delete mode 100644 pkgs/development/mobile/androidenv/make_standalone_toolchain.py_16b.patch
 delete mode 100644 pkgs/development/mobile/androidenv/make_standalone_toolchain.py_17c.patch
 create mode 100644 pkgs/development/mobile/androidenv/ndk-bundle/default.nix
 create mode 100644 pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch
 delete mode 100644 pkgs/development/mobile/androidenv/platforms-linux.nix
 delete mode 100644 pkgs/development/mobile/androidenv/platforms-macosx.nix
 create mode 100644 pkgs/development/mobile/androidenv/querypackages.sh
 delete mode 100644 pkgs/development/mobile/androidenv/repository-11.xml
 delete mode 100644 pkgs/development/mobile/androidenv/sources.nix
 delete mode 100644 pkgs/development/mobile/androidenv/support-repository.nix
 delete mode 100644 pkgs/development/mobile/androidenv/support.nix
 delete mode 100644 pkgs/development/mobile/androidenv/sys-img.xml
 delete mode 100644 pkgs/development/mobile/androidenv/sysimages.nix
 create mode 100644 pkgs/development/mobile/androidenv/tools.nix
 create mode 100644 pkgs/development/mobile/androidenv/tools/25.nix
 create mode 100644 pkgs/development/mobile/androidenv/tools/26.nix

[nixlore: this patch is 660017 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/.gitignore b/.gitignore
diff --git a/pkgs/development/mobile/androidenv/addon.xml b/pkgs/development/mobile/androidenv/addon.xml
diff --git a/pkgs/development/mobile/androidenv/addons.nix b/pkgs/development/mobile/androidenv/addons.nix
diff --git a/pkgs/development/mobile/androidenv/androidndk.nix b/pkgs/development/mobile/androidenv/androidndk.nix
diff --git a/pkgs/development/mobile/androidenv/androidndk_r8e.nix b/pkgs/development/mobile/androidenv/androidndk_r8e.nix
diff --git a/pkgs/development/mobile/androidenv/androidsdk.nix b/pkgs/development/mobile/androidenv/androidsdk.nix
diff --git a/pkgs/development/mobile/androidenv/build-app.nix b/pkgs/development/mobile/androidenv/build-app.nix
diff --git a/pkgs/development/mobile/androidenv/build-gradle-app.nix b/pkgs/development/mobile/androidenv/build-gradle-app.nix
diff --git a/pkgs/development/mobile/androidenv/build-tools-srcs-linux.nix b/pkgs/development/mobile/androidenv/build-tools-srcs-linux.nix
diff --git a/pkgs/development/mobile/androidenv/build-tools-srcs-macosx.nix b/pkgs/development/mobile/androidenv/build-tools-srcs-macosx.nix
diff --git a/pkgs/development/mobile/androidenv/build-tools.nix b/pkgs/development/mobile/androidenv/build-tools.nix
diff --git a/pkgs/development/mobile/androidenv/cmake.nix b/pkgs/development/mobile/androidenv/cmake.nix
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
diff --git a/pkgs/development/mobile/androidenv/convertaddons.xsl b/pkgs/development/mobile/androidenv/convertaddons.xsl
diff --git a/pkgs/development/mobile/androidenv/convertpackages.xsl b/pkgs/development/mobile/androidenv/convertpackages.xsl
diff --git a/pkgs/development/mobile/androidenv/convertsystemimages.xsl b/pkgs/development/mobile/androidenv/convertsystemimages.xsl
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackage.nix b/pkgs/development/mobile/androidenv/deploy-androidpackage.nix
diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
diff --git a/pkgs/development/mobile/androidenv/fetch.sh b/pkgs/development/mobile/androidenv/fetch.sh
diff --git a/pkgs/development/mobile/androidenv/generate-addons.sh b/pkgs/development/mobile/androidenv/generate-addons.sh
diff --git a/pkgs/development/mobile/androidenv/generate-addons.xsl b/pkgs/development/mobile/androidenv/generate-addons.xsl
diff --git a/pkgs/development/mobile/androidenv/generate-platforms.sh b/pkgs/development/mobile/androidenv/generate-platforms.sh
diff --git a/pkgs/development/mobile/androidenv/generate-platforms.xsl b/pkgs/development/mobile/androidenv/generate-platforms.xsl
diff --git a/pkgs/development/mobile/androidenv/generate-sources.sh b/pkgs/development/mobile/androidenv/generate-sources.sh
diff --git a/pkgs/development/mobile/androidenv/generate-sources.xsl b/pkgs/development/mobile/androidenv/generate-sources.xsl
diff --git a/pkgs/development/mobile/androidenv/generate-sysimages.sh b/pkgs/development/mobile/androidenv/generate-sysimages.sh
diff --git a/pkgs/development/mobile/androidenv/generate-sysimages.xsl b/pkgs/development/mobile/androidenv/generate-sysimages.xsl
diff --git a/pkgs/development/mobile/androidenv/generate-tools.sh b/pkgs/development/mobile/androidenv/generate-tools.sh
diff --git a/pkgs/development/mobile/androidenv/generate-tools.xsl b/pkgs/development/mobile/androidenv/generate-tools.xsl
diff --git a/pkgs/development/mobile/androidenv/generate.sh b/pkgs/development/mobile/androidenv/generate.sh
diff --git a/pkgs/development/mobile/androidenv/generated/addons.nix b/pkgs/development/mobile/androidenv/generated/addons.nix
diff --git a/pkgs/development/mobile/androidenv/generated/packages.nix b/pkgs/development/mobile/androidenv/generated/packages.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-tv.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-wear-cn.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix b/pkgs/development/mobile/androidenv/generated/system-images-android-wear.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-android.nix b/pkgs/development/mobile/androidenv/generated/system-images-android.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis.nix
diff --git a/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix b/pkgs/development/mobile/androidenv/generated/system-images-google_apis_playstore.nix
diff --git a/pkgs/development/mobile/androidenv/lldb.nix b/pkgs/development/mobile/androidenv/lldb.nix
diff --git a/pkgs/development/mobile/androidenv/make-standalone-toolchain_r10e.patch b/pkgs/development/mobile/androidenv/make-standalone-toolchain_r10e.patch
diff --git a/pkgs/development/mobile/androidenv/make-standalone-toolchain_r8e.patch b/pkgs/development/mobile/androidenv/make-standalone-toolchain_r8e.patch
diff --git a/pkgs/development/mobile/androidenv/make_standalone_toolchain.py_16b.patch b/pkgs/development/mobile/androidenv/make_standalone_toolchain.py_16b.patch
diff --git a/pkgs/development/mobile/androidenv/make_standalone_toolchain.py_17c.patch b/pkgs/development/mobile/androidenv/make_standalone_toolchain.py_17c.patch
diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch b/pkgs/development/mobile/androidenv/ndk-bundle/make_standalone_toolchain.py_18.patch
diff --git a/pkgs/development/mobile/androidenv/platform-tools.nix b/pkgs/development/mobile/androidenv/platform-tools.nix
diff --git a/pkgs/development/mobile/androidenv/platforms-linux.nix b/pkgs/development/mobile/androidenv/platforms-linux.nix
diff --git a/pkgs/development/mobile/androidenv/platforms-macosx.nix b/pkgs/development/mobile/androidenv/platforms-macosx.nix
diff --git a/pkgs/development/mobile/androidenv/querypackages.sh b/pkgs/development/mobile/androidenv/querypackages.sh
diff --git a/pkgs/development/mobile/androidenv/repository-11.xml b/pkgs/development/mobile/androidenv/repository-11.xml
diff --git a/pkgs/development/mobile/androidenv/sources.nix b/pkgs/development/mobile/androidenv/sources.nix
diff --git a/pkgs/development/mobile/androidenv/support-repository.nix b/pkgs/development/mobile/androidenv/support-repository.nix
diff --git a/pkgs/development/mobile/androidenv/support.nix b/pkgs/development/mobile/androidenv/support.nix
diff --git a/pkgs/development/mobile/androidenv/sys-img.xml b/pkgs/development/mobile/androidenv/sys-img.xml
diff --git a/pkgs/development/mobile/androidenv/sysimages.nix b/pkgs/development/mobile/androidenv/sysimages.nix
diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
diff --git a/pkgs/development/mobile/androidenv/tools/25.nix b/pkgs/development/mobile/androidenv/tools/25.nix
diff --git a/pkgs/development/mobile/androidenv/tools/26.nix b/pkgs/development/mobile/androidenv/tools/26.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/74750dc67d0b51d7eb8976a3ffb52d047490ed90.patch
