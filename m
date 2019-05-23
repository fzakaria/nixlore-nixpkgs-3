From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/80] Add pixman-musl.patch
Date: Thu, 23 May 2019 20:55:28 +0000
Message-ID: <61972.patch.8454a021a4cb@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/8454a021a4cb0f0d568b4dd43642c85164b7773e
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/pixman/pixman-musl.patch          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/pixman/pixman-musl.patch

diff --git a/pkgs/development/libraries/pixman/pixman-musl.patch b/pkgs/development/libraries/pixman/pixman-musl.patch
new file mode 100644
index 000000000000..55bb21e38cc2
--- /dev/null
+++ b/pkgs/development/libraries/pixman/pixman-musl.patch
@@ -0,0 +1,17 @@
+diff --git a/pixman/pixman-private.h b/pixman/pixman-private.h
+index 73108a0..73a5414 100644
+--- a/pixman/pixman-private.h
++++ b/pixman/pixman-private.h
+@@ -1,5 +1,3 @@
+-#include <float.h>
+-
+ #ifndef PIXMAN_PRIVATE_H
+ #define PIXMAN_PRIVATE_H
+ 
+@@ -30,6 +28,7 @@
+ #include <stdio.h>
+ #include <string.h>
+ #include <stddef.h>
++#include <float.h>
+ 
+ #include "pixman-compiler.h"
