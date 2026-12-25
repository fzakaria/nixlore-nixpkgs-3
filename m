From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geos: 3.14.1 -> 3.15.1
Date: Fri, 25 Dec 2026 17:04:25 +0000
Message-ID: <607302.patch.e5118e1f542f@nixpkgs.nixlore.dev>
In-Reply-To: <607302@nixpkgs.nixlore.dev>
References: <607302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607302/commits/e5118e1f542fff6ea93cf714c08fc1feceb4b573
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libgeos/geos/compare/3.14.1...3.15.1

Changelog: https://github.com/libgeos/geos/releases/tag/3.15.1
---
 pkgs/by-name/ge/geos/darwin-fe-invalid.patch | 31 ++++++++++++++++++++
 pkgs/by-name/ge/geos/package.nix             | 13 ++++++--
 2 files changed, 41 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ge/geos/darwin-fe-invalid.patch

diff --git a/pkgs/by-name/ge/geos/darwin-fe-invalid.patch b/pkgs/by-name/ge/geos/darwin-fe-invalid.patch
new file mode 100644
index 000000000000..e84635600104
--- /dev/null
+++ b/pkgs/by-name/ge/geos/darwin-fe-invalid.patch
@@ -0,0 +1,31 @@
+diff --git a/tests/unit/geom/EnvelopeTest.cpp b/tests/unit/geom/EnvelopeTest.cpp
+index f4f95ff..ddc17e2 100644
+--- a/tests/unit/geom/EnvelopeTest.cpp
++++ b/tests/unit/geom/EnvelopeTest.cpp
+@@ -103,8 +103,15 @@ struct test_envelope_data {
+         //ensure("FE_INEXACT raised", !std::fetestexcept(FE_INEXACT));
+ //#endif
+ #ifdef FE_INVALID
++        // Skip FE_INVALID check on optimized Apple Clang builds (macOS).
++        // Clang's optimizer fuses/reorders NaN-safe comparisons in a way that
++        // spuriously raises FE_INVALID.
++        // See: https://github.com/libgeos/geos/issues/1555
++        //      https://github.com/libgeos/geos/issues/1554
++#if !( defined(__OPTIMIZE__) && defined(__clang__) && defined(__apple_build_version__) )
+         ensure("FE_INVALID raised", !std::fetestexcept(FE_INVALID));
+ #endif
++#endif
+ #ifdef FE_OVERFLOW
+         ensure("FE_OVERFLOW raised", !std::fetestexcept(FE_OVERFLOW));
+ #endif
+@@ -265,8 +272,8 @@ void object::test<6>
+     check_intersects(small, {-1, -1}, true);
+     check_intersects(small, {5, 5}, false);
+ 
+-#if !( defined(__OPTIMIZE__) && defined(__x86_64__) && defined(__clang__) && (__clang_major__ >= 15) )
+-//  Exclude optimized Clang 15 or later on x86_64 - raises FE_INVALID
++#if !( defined(__OPTIMIZE__) && (defined(__x86_64__) || defined(__aarch64__)) && defined(__clang__) && (__clang_major__ >= 15) )
++//  Exclude optimized Clang 15 or later on x86_64/aarch64 - raises FE_INVALID
+     check_intersects(empty, {0, 0}, false);
+ #endif
+ 
diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 7d34f8ee7afb..d88abde0e89d 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -10,17 +10,24 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geos";
-  version = "3.14.1";
+  version = "3.15.1";
 
   src = fetchFromGitHub {
     owner = "libgeos";
     repo = "geos";
     tag = finalAttrs.version;
-    hash = "sha256-lOf14Qva/bbbiywbSE7GbkDQftjY0RudTOaqjllnsj4=";
+    hash = "sha256-VBEWOMDQ2jWYBUkxXWDqtXaR3gSJmdShBs4hYhyAR1w=";
   };
 
   nativeBuildInputs = [ cmake ];
 
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Skip FE_INVALID check on optimized Apple Clang builds.
+    # Clang's optimizer spuriously raises FE_INVALID during NaN comparisons.
+    # Upstream fix only covers x86_64: https://github.com/libgeos/geos/pull/1555
+    ./darwin-fe-invalid.patch
+  ];
+
   strictDeps = true;
 
   doCheck = true;
@@ -39,6 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "geosop";
     teams = [ lib.teams.geospatial ];
     pkgConfigModules = [ "geos" ];
-    changelog = "https://github.com/libgeos/geos/releases/tag/${finalAttrs.finalPackage.version}";
+    changelog = "https://github.com/libgeos/geos/releases/tag/${finalAttrs.src.tag}";
   };
 })
