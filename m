From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tenacity: 1.3.4 -> 1.3.5
Date: Sat, 19 Dec 2026 21:33:52 +0000
Message-ID: <604808.patch.086a2b93475c@nixpkgs.nixlore.dev>
In-Reply-To: <604808@nixpkgs.nixlore.dev>
References: <604808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604808/commits/086a2b93475c69a07b78bdc0eb15bb1ba687b117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219213352.RbiNvJB__VUwISIRvCiGblYLLliy57Yg-HHQUUd1pxA@z>

https://codeberg.org/tenacityteam/tenacity/releases/tag/v1.3.5

(cherry picked from commit 13a1fa12039d7ca11a33a8ea294771121d61b24a)
---
 pkgs/by-name/te/tenacity/cstdlib.patch | 26 --------------------------
 pkgs/by-name/te/tenacity/package.nix   | 14 ++++----------
 2 files changed, 4 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/te/tenacity/cstdlib.patch

diff --git a/pkgs/by-name/te/tenacity/cstdlib.patch b/pkgs/by-name/te/tenacity/cstdlib.patch
deleted file mode 100644
index ed74657c8a97..000000000000
--- a/pkgs/by-name/te/tenacity/cstdlib.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From f523f6a4272910417da6d8f02597a560a9c594e4 Mon Sep 17 00:00:00 2001
-From: Ethan Carter Edwards <ethan@ethancedwards.com>
-Date: Wed, 31 Dec 2025 21:17:39 -0500
-Subject: [PATCH] fix compilation for gcc 15
-
-Link: https://github.com/NixOS/nixpkgs/issues/475574
-
-Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
----
- libraries/lib-utility/MemoryX.h | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/libraries/lib-utility/MemoryX.h b/libraries/lib-utility/MemoryX.h
-index 2c96af17b..58bf67127 100644
---- a/libraries/lib-utility/MemoryX.h
-+++ b/libraries/lib-utility/MemoryX.h
-@@ -5,6 +5,7 @@
- #include <iterator>
- #include <memory>
- #include <new> // align_val_t and hardware_destructive_interference_size
- #include <cstdlib> // Needed for free.
-+#include <cstdint>
- #ifndef safenew
- #define safenew new
--- 
-2.47.3
diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index b871e9db42b9..9721298fedaa 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -4,7 +4,7 @@
   fetchFromCodeberg,
   cmake,
   ninja,
-  wxwidgets_3_2,
+  wxwidgets_3_3,
   gtk3,
   pkg-config,
   python3,
@@ -49,22 +49,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tenacity";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchFromCodeberg {
     owner = "tenacityteam";
     repo = "tenacity";
     fetchSubmodules = true;
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2gndOwgEJK2zDSbjcZigbhEpGv301/ygrf+EQhKp8PI=";
+    hash = "sha256-szw4BcWoBT9EY1VbPtlKGAbg4kAhZPUE9mghDm2mt4M=";
   };
 
-  # https://codeberg.org/tenacityteam/tenacity/pulls/696
-  # can be removed at next version bump
-  patches = [
-    ./cstdlib.patch
-  ];
-
   postPatch = ''
     # GIT_DESCRIBE is used for the version string and can't be passed in
     # as an option, so we substitute it instead.
@@ -158,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
     sratom
     suil
     twolame
-    wxwidgets_3_2
+    wxwidgets_3_3
     gtk3
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
