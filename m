From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bionic-prebuilt: migrate to by-name
Date: Sat, 19 Dec 2026 17:31:52 +0000
Message-ID: <604738.patch.1aac2d5bc1e8@nixpkgs.nixlore.dev>
In-Reply-To: <604738@nixpkgs.nixlore.dev>
References: <604738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604738/commits/1aac2d5bc1e8286d9f7cffe3ba178731288c8a64
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/bionic-prebuilt/ndk-version.patch      |  42 +++++
 pkgs/by-name/bi/bionic-prebuilt/package.nix   | 164 ++++++++++++++++++
 .../linux/bionic-prebuilt/default.nix         | 161 -----------------
 .../linux/bionic-prebuilt/ndk-version.patch   |  42 -----
 4 files changed, 206 insertions(+), 203 deletions(-)
 create mode 100644 pkgs/by-name/bi/bionic-prebuilt/ndk-version.patch
 create mode 100644 pkgs/by-name/bi/bionic-prebuilt/package.nix
 delete mode 100644 pkgs/os-specific/linux/bionic-prebuilt/default.nix
 delete mode 100644 pkgs/os-specific/linux/bionic-prebuilt/ndk-version.patch

diff --git a/pkgs/by-name/bi/bionic-prebuilt/ndk-version.patch b/pkgs/by-name/bi/bionic-prebuilt/ndk-version.patch
new file mode 100644
index 000000000000..a6842ed479ff
--- /dev/null
+++ b/pkgs/by-name/bi/bionic-prebuilt/ndk-version.patch
@@ -0,0 +1,42 @@
+--- a/libc/include/android/ndk-version.h	2021-04-01 16:08:03.109183965 +0300
++++ b/libc/include/android/ndk-version.h	2021-04-01 16:07:19.811424641 +0300
+@@ -0,0 +1,39 @@
++#pragma once
++
++/**
++ * Set to 1 if this is an NDK, unset otherwise. See
++ * https://android.googlesource.com/platform/bionic/+/master/docs/defines.md.
++ */
++#define __ANDROID_NDK__ 1
++
++/**
++ * Major version of this NDK.
++ *
++ * For example: 16 for r16.
++ */
++#define __NDK_MAJOR__ 22
++
++/**
++ * Minor version of this NDK.
++ *
++ * For example: 0 for r16 and 1 for r16b.
++ */
++#define __NDK_MINOR__ 0
++
++/**
++ * Set to 0 if this is a release build, or 1 for beta 1,
++ * 2 for beta 2, and so on.
++ */
++#define __NDK_BETA__ 0
++
++/**
++ * Build number for this NDK.
++ *
++ * For a local development build of the NDK, this is -1.
++ */
++#define __NDK_BUILD__ 7026061
++
++/**
++ * Set to 1 if this is a canary build, 0 if not.
++ */
++#define __NDK_CANARY__ 0
diff --git a/pkgs/by-name/bi/bionic-prebuilt/package.nix b/pkgs/by-name/bi/bionic-prebuilt/package.nix
new file mode 100644
index 000000000000..bc5e42e6ce3f
--- /dev/null
+++ b/pkgs/by-name/bi/bionic-prebuilt/package.nix
@@ -0,0 +1,164 @@
+{
+  stdenv,
+  stdenvNoCC,
+  lib,
+  fetchzip,
+  pkgs,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+}:
+let
+
+  choosePlatform =
+    let
+      pname = stdenv.hostPlatform.parsed.cpu.name;
+    in
+    pset: pset.${pname} or (throw "bionic-prebuilt: unsupported platform ${pname}");
+
+  prebuilt_crt = choosePlatform {
+    aarch64 = fetchzip {
+      url = "https://android.googlesource.com/platform/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/+archive/98dce673ad97a9640c5d90bbb1c718e75c21e071/lib/gcc/aarch64-linux-android/4.9.x.tar.gz";
+      hash = "sha256-LLD2OJi78sNN5NulOsJZl7Ei4F1EUYItGG6eUsKWULc=";
+      stripRoot = false;
+    };
+    x86_64 = fetchzip {
+      url = "https://android.googlesource.com/platform/prebuilts/gcc/linux-x86/x86/x86_64-linux-android-4.9/+archive/7e8507d2a2d4df3bced561b894576de70f065be4/lib/gcc/x86_64-linux-android/4.9.x.tar.gz";
+      hash = "sha256-y7CFLF76pTlj+oYev9taBnL2nlT3+Tx8c6wmicWmKEw=";
+      stripRoot = false;
+    };
+  };
+
+  prebuilt_libs = choosePlatform {
+    aarch64 = fetchzip {
+      url = "https://android.googlesource.com/platform/prebuilts/ndk/+archive/f2c77d8ba8a7f5c2d91771e31164f29be0b8ff98/platform/platforms/android-30/arch-arm64/usr/lib.tar.gz";
+      hash = "sha256-TZBV7+D1QvKOCEi+VNGT5SStkgj0xRbyWoLH65zSrjw=";
+      stripRoot = false;
+    };
+    x86_64 = fetchzip {
+      url = "https://android.googlesource.com/platform/prebuilts/ndk/+archive/f2c77d8ba8a7f5c2d91771e31164f29be0b8ff98/platform/platforms/android-30/arch-x86_64/usr/lib64.tar.gz";
+      hash = "sha256-n2EuOKy3RGKmEYofNlm+vDDBuiQRuAJEJT6wq6NEJQs=";
+      stripRoot = false;
+    };
+  };
+
+  prebuilt_ndk_crt = choosePlatform {
+    aarch64 = fetchzip {
+      url = "https://android.googlesource.com/toolchain/prebuilts/ndk/r23/+archive/6c5fa4c0d3999b9ee932f6acbd430eb2f31f3151/toolchains/llvm/prebuilt/linux-x86_64/sysroot/usr/lib/aarch64-linux-android/30.tar.gz";
+      hash = "sha256-KHw+cCwAwlm+5Nwp1o8WONqdi4BBDhFaVVr+7GxQ5uE=";
+      stripRoot = false;
+    };
+    x86_64 = fetchzip {
+      url = "https://android.googlesource.com/toolchain/prebuilts/ndk/r23/+archive/6c5fa4c0d3999b9ee932f6acbd430eb2f31f3151/toolchains/llvm/prebuilt/linux-x86_64/sysroot/usr/lib/x86_64-linux-android/30.tar.gz";
+      hash = "sha256-XEd7L3cBzn+1pKfji40V92G/uZhHSMMuZcRZaiKkLnk=";
+      stripRoot = false;
+    };
+  };
+
+  ndk_support_headers = fetchzip {
+    url = "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/0e7f808fa26cce046f444c9616d9167dafbfb272/clang-r416183b/include/c++/v1/support.tar.gz";
+    hash = "sha256-NBv7Pk1CEaz8ns9moleEERr3x/rFmVmG33LgFSeO6fY=";
+    stripRoot = false;
+  };
+
+  kernelHeaders = pkgs.makeLinuxHeaders {
+    version = "android-common-11-5.4";
+    src = fetchzip {
+      url = "https://android.googlesource.com/kernel/common/+archive/48ffcbf0b9e7f0280bfb8c32c68da0aaf0fdfef6.tar.gz";
+      hash = "sha256-cylYnJqVet1TURj+wahXhPk0gi7o2NSax22XzCqt7Pg=";
+      stripRoot = false;
+    };
+  };
+
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bionic-prebuilt";
+  version = "ndk-release-r23";
+  name = "${stdenv.hostPlatform.parsed.cpu.name}-${finalAttrs.pname}-${finalAttrs.version}";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://android.googlesource.com/platform/bionic/+archive/00e8ce1142d8823b0d2fc8a98b40119b0f1f02cd.tar.gz";
+    hash = "sha256-oaGscyXu85za6o42WbPyDIJTj8KUn93flpspwMmt5YM=";
+    stripRoot = false;
+  };
+
+  env.NIX_DONT_SET_RPATH = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  patches = [
+    ./ndk-version.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace libc/include/sys/cdefs.h --replace-fail \
+      "__has_builtin(__builtin_umul_overflow)" "1"
+    substituteInPlace libc/include/bits/ioctl.h --replace-fail \
+      "!defined(BIONIC_IOCTL_NO_SIGNEDNESS_OVERLOAD)" "0"
+  '';
+
+  installPhase = ''
+    # copy the bionic headers
+    mkdir -p $out/include/support $out/include/android
+    cp -vr libc/include/* $out/include
+    # copy the kernel headers
+    cp -vr ${kernelHeaders}/include/*  $out/include/
+
+    chmod -R +w $out/include/linux
+
+    # fix a bunch of kernel headers so that things can actually be found
+    sed -i 's,struct epoll_event {,#include <bits/epoll_event.h>\nstruct Xepoll_event {,' $out/include/linux/eventpoll.h
+    sed -i 's,struct in_addr {,typedef unsigned int in_addr_t;\nstruct in_addr {,' $out/include/linux/in.h
+    sed -i 's,struct udphdr {,struct Xudphdr {,' $out/include/linux/udp.h
+    sed -i 's,union semun {,union Xsemun {,' $out/include/linux/sem.h
+    sed -i 's,struct __kernel_sockaddr_storage,#define sockaddr_storage __kernel_sockaddr_storage\nstruct __kernel_sockaddr_storage,' $out/include/linux/socket.h
+    sed -i 's,#ifndef __UAPI_DEF_.*$,#if 1,' $out/include/linux/libc-compat.h
+    substituteInPlace $out/include/linux/in.h --replace-fail "__be32		imr_" "struct in_addr		imr_"
+    substituteInPlace $out/include/linux/in.h --replace-fail "__be32		imsf_" "struct in_addr		imsf_"
+    substituteInPlace $out/include/linux/sysctl.h --replace-fail "__unused" "_unused"
+
+    # what could possibly live in <linux/compiler.h>
+    touch $out/include/linux/compiler.h
+
+    # copy the support headers
+    cp -vr ${ndk_support_headers}* $out/include/support/
+
+    mkdir $out/lib
+    cp -v ${prebuilt_crt.out}/*.o $out/lib/
+    cp -v ${prebuilt_crt.out}/libgcc.a $out/lib/
+    cp -v ${prebuilt_ndk_crt.out}/*.o $out/lib/
+  ''
+  + lib.optionalString enableShared ''
+    for i in libc.so libm.so libdl.so liblog.so; do
+      cp -v ${prebuilt_libs.out}/$i $out/lib/
+    done
+  ''
+  + lib.optionalString enableStatic ''
+    # no liblog.a; while it's also part of the base libraries,
+    # it's only available as shared object in the prebuilts.
+    for i in libc.a libm.a libdl.a; do
+      cp -v ${prebuilt_ndk_crt.out}/$i $out/lib/
+    done
+  ''
+  + ''
+    mkdir -p $dev/include
+    cp -v $out/include/*.h $dev/include/
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+  passthru.linuxHeaders = kernelHeaders;
+
+  meta = {
+    description = "Android libc implementation";
+    homepage = "https://android.googlesource.com/platform/bionic/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ s1341 ];
+  };
+})
diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
deleted file mode 100644
index aa03ca4e81e7..000000000000
--- a/pkgs/os-specific/linux/bionic-prebuilt/default.nix
+++ /dev/null
@@ -1,161 +0,0 @@
-{
-  stdenv,
-  stdenvNoCC,
-  lib,
-  fetchzip,
-  pkgs,
-  enableStatic ? stdenv.hostPlatform.isStatic,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-}:
-let
-
-  choosePlatform =
-    let
-      pname = stdenv.hostPlatform.parsed.cpu.name;
-    in
-    pset: pset.${pname} or (throw "bionic-prebuilt: unsupported platform ${pname}");
-
-  prebuilt_crt = choosePlatform {
-    aarch64 = fetchzip {
-      url = "https://android.googlesource.com/platform/prebuilts/gcc/linux-x86/aarch64/aarch64-linux-android-4.9/+archive/98dce673ad97a9640c5d90bbb1c718e75c21e071/lib/gcc/aarch64-linux-android/4.9.x.tar.gz";
-      hash = "sha256-LLD2OJi78sNN5NulOsJZl7Ei4F1EUYItGG6eUsKWULc=";
-      stripRoot = false;
-    };
-    x86_64 = fetchzip {
-      url = "https://android.googlesource.com/platform/prebuilts/gcc/linux-x86/x86/x86_64-linux-android-4.9/+archive/7e8507d2a2d4df3bced561b894576de70f065be4/lib/gcc/x86_64-linux-android/4.9.x.tar.gz";
-      hash = "sha256-y7CFLF76pTlj+oYev9taBnL2nlT3+Tx8c6wmicWmKEw=";
-      stripRoot = false;
-    };
-  };
-
-  prebuilt_libs = choosePlatform {
-    aarch64 = fetchzip {
-      url = "https://android.googlesource.com/platform/prebuilts/ndk/+archive/f2c77d8ba8a7f5c2d91771e31164f29be0b8ff98/platform/platforms/android-30/arch-arm64/usr/lib.tar.gz";
-      hash = "sha256-TZBV7+D1QvKOCEi+VNGT5SStkgj0xRbyWoLH65zSrjw=";
-      stripRoot = false;
-    };
-    x86_64 = fetchzip {
-      url = "https://android.googlesource.com/platform/prebuilts/ndk/+archive/f2c77d8ba8a7f5c2d91771e31164f29be0b8ff98/platform/platforms/android-30/arch-x86_64/usr/lib64.tar.gz";
-      hash = "sha256-n2EuOKy3RGKmEYofNlm+vDDBuiQRuAJEJT6wq6NEJQs=";
-      stripRoot = false;
-    };
-  };
-
-  prebuilt_ndk_crt = choosePlatform {
-    aarch64 = fetchzip {
-      url = "https://android.googlesource.com/toolchain/prebuilts/ndk/r23/+archive/6c5fa4c0d3999b9ee932f6acbd430eb2f31f3151/toolchains/llvm/prebuilt/linux-x86_64/sysroot/usr/lib/aarch64-linux-android/30.tar.gz";
-      hash = "sha256-KHw+cCwAwlm+5Nwp1o8WONqdi4BBDhFaVVr+7GxQ5uE=";
-      stripRoot = false;
-    };
-    x86_64 = fetchzip {
-      url = "https://android.googlesource.com/toolchain/prebuilts/ndk/r23/+archive/6c5fa4c0d3999b9ee932f6acbd430eb2f31f3151/toolchains/llvm/prebuilt/linux-x86_64/sysroot/usr/lib/x86_64-linux-android/30.tar.gz";
-      hash = "sha256-XEd7L3cBzn+1pKfji40V92G/uZhHSMMuZcRZaiKkLnk=";
-      stripRoot = false;
-    };
-  };
-
-  ndk_support_headers = fetchzip {
-    url = "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/0e7f808fa26cce046f444c9616d9167dafbfb272/clang-r416183b/include/c++/v1/support.tar.gz";
-    hash = "sha256-NBv7Pk1CEaz8ns9moleEERr3x/rFmVmG33LgFSeO6fY=";
-    stripRoot = false;
-  };
-
-  kernelHeaders = pkgs.makeLinuxHeaders {
-    version = "android-common-11-5.4";
-    src = fetchzip {
-      url = "https://android.googlesource.com/kernel/common/+archive/48ffcbf0b9e7f0280bfb8c32c68da0aaf0fdfef6.tar.gz";
-      hash = "sha256-cylYnJqVet1TURj+wahXhPk0gi7o2NSax22XzCqt7Pg=";
-      stripRoot = false;
-    };
-  };
-
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "bionic-prebuilt";
-  version = "ndk-release-r23";
-  name = "${stdenv.hostPlatform.parsed.cpu.name}-${finalAttrs.pname}-${finalAttrs.version}";
-
-  src = fetchzip {
-    url = "https://android.googlesource.com/platform/bionic/+archive/00e8ce1142d8823b0d2fc8a98b40119b0f1f02cd.tar.gz";
-    hash = "sha256-oaGscyXu85za6o42WbPyDIJTj8KUn93flpspwMmt5YM=";
-    stripRoot = false;
-  };
-
-  env.NIX_DONT_SET_RPATH = true;
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  patches = [
-    ./ndk-version.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace libc/include/sys/cdefs.h --replace-fail \
-      "__has_builtin(__builtin_umul_overflow)" "1"
-    substituteInPlace libc/include/bits/ioctl.h --replace-fail \
-      "!defined(BIONIC_IOCTL_NO_SIGNEDNESS_OVERLOAD)" "0"
-  '';
-
-  installPhase = ''
-    # copy the bionic headers
-    mkdir -p $out/include/support $out/include/android
-    cp -vr libc/include/* $out/include
-    # copy the kernel headers
-    cp -vr ${kernelHeaders}/include/*  $out/include/
-
-    chmod -R +w $out/include/linux
-
-    # fix a bunch of kernel headers so that things can actually be found
-    sed -i 's,struct epoll_event {,#include <bits/epoll_event.h>\nstruct Xepoll_event {,' $out/include/linux/eventpoll.h
-    sed -i 's,struct in_addr {,typedef unsigned int in_addr_t;\nstruct in_addr {,' $out/include/linux/in.h
-    sed -i 's,struct udphdr {,struct Xudphdr {,' $out/include/linux/udp.h
-    sed -i 's,union semun {,union Xsemun {,' $out/include/linux/sem.h
-    sed -i 's,struct __kernel_sockaddr_storage,#define sockaddr_storage __kernel_sockaddr_storage\nstruct __kernel_sockaddr_storage,' $out/include/linux/socket.h
-    sed -i 's,#ifndef __UAPI_DEF_.*$,#if 1,' $out/include/linux/libc-compat.h
-    substituteInPlace $out/include/linux/in.h --replace-fail "__be32		imr_" "struct in_addr		imr_"
-    substituteInPlace $out/include/linux/in.h --replace-fail "__be32		imsf_" "struct in_addr		imsf_"
-    substituteInPlace $out/include/linux/sysctl.h --replace-fail "__unused" "_unused"
-
-    # what could possibly live in <linux/compiler.h>
-    touch $out/include/linux/compiler.h
-
-    # copy the support headers
-    cp -vr ${ndk_support_headers}* $out/include/support/
-
-    mkdir $out/lib
-    cp -v ${prebuilt_crt.out}/*.o $out/lib/
-    cp -v ${prebuilt_crt.out}/libgcc.a $out/lib/
-    cp -v ${prebuilt_ndk_crt.out}/*.o $out/lib/
-  ''
-  + lib.optionalString enableShared ''
-    for i in libc.so libm.so libdl.so liblog.so; do
-      cp -v ${prebuilt_libs.out}/$i $out/lib/
-    done
-  ''
-  + lib.optionalString enableStatic ''
-    # no liblog.a; while it's also part of the base libraries,
-    # it's only available as shared object in the prebuilts.
-    for i in libc.a libm.a libdl.a; do
-      cp -v ${prebuilt_ndk_crt.out}/$i $out/lib/
-    done
-  ''
-  + ''
-    mkdir -p $dev/include
-    cp -v $out/include/*.h $dev/include/
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-  passthru.linuxHeaders = kernelHeaders;
-
-  meta = {
-    description = "Android libc implementation";
-    homepage = "https://android.googlesource.com/platform/bionic/";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ s1341 ];
-  };
-})
diff --git a/pkgs/os-specific/linux/bionic-prebuilt/ndk-version.patch b/pkgs/os-specific/linux/bionic-prebuilt/ndk-version.patch
deleted file mode 100644
index a6842ed479ff..000000000000
--- a/pkgs/os-specific/linux/bionic-prebuilt/ndk-version.patch
+++ /dev/null
@@ -1,42 +0,0 @@
---- a/libc/include/android/ndk-version.h	2021-04-01 16:08:03.109183965 +0300
-+++ b/libc/include/android/ndk-version.h	2021-04-01 16:07:19.811424641 +0300
-@@ -0,0 +1,39 @@
-+#pragma once
-+
-+/**
-+ * Set to 1 if this is an NDK, unset otherwise. See
-+ * https://android.googlesource.com/platform/bionic/+/master/docs/defines.md.
-+ */
-+#define __ANDROID_NDK__ 1
-+
-+/**
-+ * Major version of this NDK.
-+ *
-+ * For example: 16 for r16.
-+ */
-+#define __NDK_MAJOR__ 22
-+
-+/**
-+ * Minor version of this NDK.
-+ *
-+ * For example: 0 for r16 and 1 for r16b.
-+ */
-+#define __NDK_MINOR__ 0
-+
-+/**
-+ * Set to 0 if this is a release build, or 1 for beta 1,
-+ * 2 for beta 2, and so on.
-+ */
-+#define __NDK_BETA__ 0
-+
-+/**
-+ * Build number for this NDK.
-+ *
-+ * For a local development build of the NDK, this is -1.
-+ */
-+#define __NDK_BUILD__ 7026061
-+
-+/**
-+ * Set to 1 if this is a canary build, 0 if not.
-+ */
-+#define __NDK_CANARY__ 0
