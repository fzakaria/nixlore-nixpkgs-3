From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] json-glib: fix CVE-2026-120194
Date: Thu, 24 Dec 2026 09:42:21 +0000
Message-ID: <606832.patch.675070352893@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6750703528935e762a6b4859e420dbaed1fd4d87
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094221.PUbf-G5hK99Kxj5NBXQ95g9O_3en9XSZyf2i7Df9pUM@z>

CVE-2026-120194
https://github.com/NixOS/nixpkgs/issues/581718
https://gitlab.gnome.org/GNOME/json-glib/-/issues/96

(cherry picked from commit d7dd6632bb139c5af24a728b255e93253f629fad)
---
 pkgs/by-name/js/json-glib/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/js/json-glib/package.nix b/pkgs/by-name/js/json-glib/package.nix
index 1439ceb1e8fc..8c839d6d8442 100644
--- a/pkgs/by-name/js/json-glib/package.nix
+++ b/pkgs/by-name/js/json-glib/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   docutils,
   glib,
   meson,
@@ -40,6 +41,22 @@ stdenv.mkDerivation rec {
   patches = [
     # Add option for changing installation path of installed tests.
     ./meson-add-installed-tests-prefix-option.patch
+
+    # Required for the CVE-2026-120194 patch to apply
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/json-glib/-/merge_requests/105.patch";
+      hash = "sha256-YvVgLSCS+TxQECSt0HgF3oiDdcjAfIGcIJxIr1Sw7rI=";
+    })
+    # Required for the CVE-2026-120194 patch to apply
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/json-glib/-/commit/9ca49338a42b0ffa63bfa96cebc3756d9bab3b7d.patch";
+      hash = "sha256-xyDqvJZGMSi8CroDc1Wwk+2u4l84VVmFCUmUOmDFseM=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-120194.patch";
+      url = "https://gitlab.gnome.org/GNOME/json-glib/-/merge_requests/109.diff";
+      hash = "sha256-BHVuGEqakzFDivwZ/+afKgX2tvBoox6RQ2whv06eyXw=";
+    })
   ];
 
   strictDeps = true;
