From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qimgv: 0.9 -> 0.9.1
Date: Tue, 05 May 2020 00:29:30 +0000
Message-ID: <86859.patch.d0de28e20aec@nixpkgs.nixlore.dev>
In-Reply-To: <86859@nixpkgs.nixlore.dev>
References: <86859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86859/commits/d0de28e20aec2a1d6c6ecfbcc92c5cc1884f7822
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/easymodo/qimgv/compare/v0.9...v0.9.1
---
 pkgs/applications/graphics/qimgv/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
index 4bbf6aa31d3d..2b24a34fbc25 100644
--- a/pkgs/applications/graphics/qimgv/default.nix
+++ b/pkgs/applications/graphics/qimgv/default.nix
@@ -16,25 +16,15 @@
 
 mkDerivation rec {
   pname = "qimgv";
-  version = "0.9";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "easymodo";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1yynjk47gjf2kjfb0ak4blxpb5irgqc1k59z726lwjd6gvg689fl";
+    sha256 = "0b2hddps969gjim2r9a22zaxmnzp600av2zz6icq66ksfrx1rpac";
   };
 
-  patches = [
-    # QtAtomicInt's `storeRelaxed` was introduced in Qt 5.14, while nixpkgs only
-    # has Qt 5.12. This appears to be the only instance of Qt 5.12
-    # incompatibility, and will be fixed in the next release.
-    (fetchpatch {
-      url = "https://github.com/easymodo/qimgv/commit/a39d6086ceb9445d2c16943e0719096a99920bf8.patch";
-      sha256 = "1z3ngv6i316hrdcdzig4jg6bcdbgfxjaxvm2jcfcw2dnfbfiq47s";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkgconfig
