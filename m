From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: skip CoreText in harfbust shape test
Date: Wed, 30 Dec 2026 19:34:00 +0000
Message-ID: <609544.patch.ac1c7cda9166@nixpkgs.nixlore.dev>
In-Reply-To: <609544@nixpkgs.nixlore.dev>
References: <609544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609544/commits/ac1c7cda9166007f8c3ab63130602a638f389ee6
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test relies on the assumption that CoreText is unable to handle
non-standard OpenType features supported by harfbuzz, tested through a
specially crafted font called HarfBust.
Support for these apparently has been added to CoreText in macOS 27.2,
so the test result depends on the macOS version the tests are run on.

Upstream issue: https://github.com/harfbuzz/harfbuzz/issues/7102

More information about HarfBust on https://behdad.github.io/harfbust/
---
 .../by-name/ha/harfbuzz/harfbust-skip-coretext.patch | 12 ++++++++++++
 pkgs/by-name/ha/harfbuzz/package.nix                 | 10 ++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ha/harfbuzz/harfbust-skip-coretext.patch

diff --git a/pkgs/by-name/ha/harfbuzz/harfbust-skip-coretext.patch b/pkgs/by-name/ha/harfbuzz/harfbust-skip-coretext.patch
new file mode 100644
index 000000000000..b42764f388bd
--- /dev/null
+++ b/pkgs/by-name/ha/harfbuzz/harfbust-skip-coretext.patch
@@ -0,0 +1,12 @@
+diff --git a/test/shape/data/in-house/tests/harfbust.tests b/test/shape/data/in-house/tests/harfbust.tests
+index ecccd452e..89c12d81a 100644
+--- a/test/shape/data/in-house/tests/harfbust.tests
++++ b/test/shape/data/in-house/tests/harfbust.tests
+@@ -1,6 +1,6 @@
+ ../fonts/HarfBust.ttf;;U+0048,U+0061,U+0072,U+0066,U+0042,U+0075,U+007A,U+007A;[H=0+1022|a=1+990|r=2+710|f=3+574|B=4+980|u=5+1022|z=6+790|z=7+790]
+ ../fonts/HarfBust.ttf;;U+0048,U+0061,U+0072,U+0066,U+0052,U+0075,U+0073,U+0074;[H=0+1022|a=1+990|r=2+710|f=3+574|R=4+976|u=5+1022|s=6+972|t=7+625]
+-@shapers=ot,coretext
++@shapers=ot
+ ../fonts/HarfBust.ttf;;U+0048,U+0061,U+0072,U+0066,U+0042,U+0075,U+0073,U+0074;[H=0+1022|a=1+990|r=2+710|f=3+574|B=4+980|u=5+1022|s=6+972|t=7+625]
+ @shapers=harfrust,uniscribe,directwrite
+ ../fonts/HarfBust.ttf;;U+0048,U+0061,U+0072,U+0066,U+0042,U+0075,U+0073,U+0074;[harfbuzz=0+1671]
diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index c71f7306fcec..f7fbcea5d166 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -51,6 +51,16 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./disable-check-symbols-test.patch
     ./fix-disabled-vector-tests.patch
+
+    # This test relies on the assumption that CoreText is unable to handle
+    # non-standard OpenType features supported by harfbuzz, tested through a
+    # specially crafted font called HarfBust.
+    # Support for these apparently has been added to CoreText in macOS 27.2,
+    # so the test result depends on the macOS version the tests are run on.
+    #
+    # Upstream issue: https://github.com/harfbuzz/harfbuzz/issues/7102
+    # More information about HarfBust on https://behdad.github.io/harfbust/
+    ./harfbust-skip-coretext.patch
   ];
 
   postPatch = ''
