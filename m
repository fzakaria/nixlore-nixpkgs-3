From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] circuit-artist: 1.0.5-unstable-2026-07-07 -> 1.0.5-unstable-2026-12-13
Date: Tue, 15 Dec 2026 12:43:34 +0000
Message-ID: <602756.patch.cef802e8ec28@nixpkgs.nixlore.dev>
In-Reply-To: <602756@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756/commits/cef802e8ec281f1dc3dade9aa3562361461346d4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../fix-tinycthread-glibc.patch               | 27 +++++++++++++++++++
 pkgs/by-name/ci/circuit-artist/package.nix    | 12 ++++++---
 2 files changed, 36 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ci/circuit-artist/fix-tinycthread-glibc.patch

diff --git a/pkgs/by-name/ci/circuit-artist/fix-tinycthread-glibc.patch b/pkgs/by-name/ci/circuit-artist/fix-tinycthread-glibc.patch
new file mode 100644
index 000000000000..7799934913cd
--- /dev/null
+++ b/pkgs/by-name/ci/circuit-artist/fix-tinycthread-glibc.patch
@@ -0,0 +1,27 @@
+From 2c94aea943e522935cfd89482101435042dbaad4 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Tue, 15 Dec 2026 09:08:37 -0300
+Subject: [PATCH] Fix tinycthread build with glibc 2.44
+
+Assisted-by: Claude Code (claude-opus-5-5)
+---
+ third_party/tinycthread/tinycthread.h | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/third_party/tinycthread/tinycthread.h b/third_party/tinycthread/tinycthread.h
+index 2fc7f62..c24da8d 100644
+--- a/third_party/tinycthread/tinycthread.h
++++ b/third_party/tinycthread/tinycthread.h
+@@ -80,6 +80,9 @@ extern "C" {
+ #endif
+ 
+ /* Generic includes */
++/* stdlib.h must come before the once_flag/call_once defines below: with
++   _GNU_SOURCE, glibc declares C23 once_flag and call_once in it. */
++#include <stdlib.h>
+ #include <time.h>
+ 
+ /* Platform specific includes */
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
index f9a04a845edd..6aef9a43ee43 100644
--- a/pkgs/by-name/ci/circuit-artist/package.nix
+++ b/pkgs/by-name/ci/circuit-artist/package.nix
@@ -12,16 +12,22 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "circuit-artist";
-  version = "1.0.5-unstable-2026-07-07";
+  version = "1.0.5-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "lets-all-be-stupid-forever";
     repo = "circuit-artist";
     fetchSubmodules = true;
-    rev = "abfbbcaea303b457c9fe7e4750096b262f0b9038";
-    hash = "sha256-LZL4yO4vN2QJb23LEj8kQ5zavnCqc3TMMZ9vm3dv5dM=";
+    rev = "9e10bf0f7c7dceed1f2ead21cc2e3ba43b07affc";
+    hash = "sha256-bz1v3lZB/CgHlGpA/1i3WJlDAZNHGx4F5suL/PDt5pQ=";
   };
 
+  patches = [
+    # Fix build with glibc 2.44
+    # https://github.com/lets-all-be-stupid-forever/circuit-artist/pull/23
+    ./fix-tinycthread-glibc.patch
+  ];
+
   __structuredAttrs = true;
   strictDeps = true;
 
