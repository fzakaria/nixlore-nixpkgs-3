From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox: Replace patch from bugzilla with local analog
Date: Sun, 07 Feb 2016 08:14:27 +0000
Message-ID: <12860.patch.9bb88ae2cf0e@nixpkgs.nixlore.dev>
In-Reply-To: <12860@nixpkgs.nixlore.dev>
References: <12860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12860/commits/9bb88ae2cf0edc3c770c9ec4f9b85e33e8231673
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure it it exactly same one, due patch link to bugzilla
are dead. I take this one from gentoo.
---
 pkgs/misc/emulators/dosbox/default.nix  |  7 ++-----
 pkgs/misc/emulators/dosbox/gcc46+.patch | 11 +++++++++++
 2 files changed, 13 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/misc/emulators/dosbox/gcc46+.patch

diff --git a/pkgs/misc/emulators/dosbox/default.nix b/pkgs/misc/emulators/dosbox/default.nix
index 2525cafc28b6..8a8eb2a1594e 100644
--- a/pkgs/misc/emulators/dosbox/default.nix
+++ b/pkgs/misc/emulators/dosbox/default.nix
@@ -9,11 +9,8 @@ stdenv.mkDerivation rec {
   };
 
   patches =
-    [ # Fix building with GCC 4.6.
-      (fetchurl {
-        url = "http://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/games-emulation/dosbox/files/dosbox-0.74-gcc46.patch?revision=1.1";
-        sha256 = "03iv1ph7fccfw327ngnhvzwyiix7fsbdb5mmpxivzkidhlrssxq9";
-      })
+    [ # Fix building with GCC 4.6+.
+      ./gcc46+.patch
     ];
 
   patchFlags = "-p0";
diff --git a/pkgs/misc/emulators/dosbox/gcc46+.patch b/pkgs/misc/emulators/dosbox/gcc46+.patch
new file mode 100644
index 000000000000..076f1c7d22a8
--- /dev/null
+++ b/pkgs/misc/emulators/dosbox/gcc46+.patch
@@ -0,0 +1,11 @@
+--- include/dos_inc.h.old   2011-04-28 08:46:04.505011354 +0200
++++ include/dos_inc.h   2011-04-28 08:46:27.104408178 +0200
+@@ -21,6 +21,7 @@
+ #ifndef DOSBOX_DOS_INC_H
+ #define DOSBOX_DOS_INC_H
+ 
++#include <cstddef>
+ #ifndef DOSBOX_DOS_SYSTEM_H
+ #include "dos_system.h"
+ #endif
+
