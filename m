From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aria2: fix build with nettle 4.0
Date: Sun, 20 Dec 2026 19:02:18 +0000
Message-ID: <605168.patch.a8149099519e@nixpkgs.nixlore.dev>
In-Reply-To: <605168@nixpkgs.nixlore.dev>
References: <605168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605168/commits/a8149099519e2012d4570c2f10c532148b5442ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aria2/nettle-4-compat.patch | 33 +++++++++++++++++++++
 pkgs/by-name/ar/aria2/package.nix           |  5 ++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ar/aria2/nettle-4-compat.patch

diff --git a/pkgs/by-name/ar/aria2/nettle-4-compat.patch b/pkgs/by-name/ar/aria2/nettle-4-compat.patch
new file mode 100644
index 000000000000..a0f65eb3814d
--- /dev/null
+++ b/pkgs/by-name/ar/aria2/nettle-4-compat.patch
@@ -0,0 +1,33 @@
+From be1caa2db4912df28d4d9236beb64e7a17b8cdfe Mon Sep 17 00:00:00 2001
+From: Antonio Rojas <arojas@archlinux.org>
+Date: Tue, 19 May 2026 16:20:16 +0800
+Subject: [PATCH] Fix build against nettle 4.0
+
+---
+ src/LibnettleMessageDigestImpl.cc | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/LibnettleMessageDigestImpl.cc b/src/LibnettleMessageDigestImpl.cc
+index c6c2d7cec6..d85c42ed37 100644
+--- a/src/LibnettleMessageDigestImpl.cc
++++ b/src/LibnettleMessageDigestImpl.cc
+@@ -36,6 +36,7 @@
+ #include "MessageDigestImpl.h"
+ 
+ #include <nettle/nettle-meta.h>
++#include <nettle/version.h>
+ 
+ #include "Adler32MessageDigestImpl.h"
+ 
+@@ -69,7 +70,11 @@ class MessageDigestBase : public MessageDigestImpl {
+   }
+   virtual void digest(unsigned char* md) CXX11_OVERRIDE
+   {
++#if NETTLE_VERSION_MAJOR > 3
++    hash->digest(ctx_.get(), md);
++#else
+     hash->digest(ctx_.get(), getDigestLength(), md);
++#endif
+   }
+ 
+ private:
diff --git a/pkgs/by-name/ar/aria2/package.nix b/pkgs/by-name/ar/aria2/package.nix
index 272b4498f3d1..1bb1237eb711 100644
--- a/pkgs/by-name/ar/aria2/package.nix
+++ b/pkgs/by-name/ar/aria2/package.nix
@@ -26,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-xbiNSg/Z+CA0x0DQfMNsWdA+TATyX6dCeW2Nf3L3Kfs=";
   };
 
+  patches = [
+    # https://github.com/aria2/aria2/pull/2358
+    ./nettle-4-compat.patch
+  ];
+
   strictDeps = true;
   nativeBuildInputs = [
     pkg-config
