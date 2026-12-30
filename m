From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzz: disable harfbust shape test on CoreText
Date: Wed, 30 Dec 2026 19:34:00 +0000
Message-ID: <609544.patch.002ca3a49cff@nixpkgs.nixlore.dev>
In-Reply-To: <609544@nixpkgs.nixlore.dev>
References: <609544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609544/commits/002ca3a49cff6d67fb84f6b6e13b67d51789792b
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
 pkgs/by-name/ha/harfbuzz/disable-harfbust-test.patch | 12 ++++++++++++
 pkgs/by-name/ha/harfbuzz/package.nix                 | 11 +++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ha/harfbuzz/disable-harfbust-test.patch

diff --git a/pkgs/by-name/ha/harfbuzz/disable-harfbust-test.patch b/pkgs/by-name/ha/harfbuzz/disable-harfbust-test.patch
new file mode 100644
index 000000000000..49ac4781c770
--- /dev/null
+++ b/pkgs/by-name/ha/harfbuzz/disable-harfbust-test.patch
@@ -0,0 +1,12 @@
+diff --git a/test/shape/data/in-house/meson.build b/test/shape/data/in-house/meson.build
+index a26f373b4..dccf7cd7a 100644
+--- a/test/shape/data/in-house/meson.build
++++ b/test/shape/data/in-house/meson.build
+@@ -30,7 +30,6 @@ in_house_tests = [
+   'graphite2-clusters.tests',
+   'hangul-calt.tests',
+   'hangul-jamo.tests',
+-  'harfbust.tests',
+   'hebrew-diacritics.tests',
+   'hyphens.tests',
+   'indic-broken-cluster-reph.tests',
diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index c71f7306fcec..fb63d9f993dc 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -51,6 +51,17 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./disable-check-symbols-test.patch
     ./fix-disabled-vector-tests.patch
+  ]
+  ++ lib.optionals withCoreText [
+    # This test relies on the assumption that CoreText is unable to handle
+    # non-standard OpenType features supported by harfbuzz, tested through a
+    # specially crafted font called HarfBust.
+    # Support for these apparently has been added to CoreText in macOS 27.2,
+    # so the test result depends on the macOS version the tests are run on.
+    #
+    # Upstream issue: https://github.com/harfbuzz/harfbuzz/issues/7102
+    # More information about HarfBust on https://behdad.github.io/harfbust/
+    ./disable-harfbust-test.patch
   ];
 
   postPatch = ''
