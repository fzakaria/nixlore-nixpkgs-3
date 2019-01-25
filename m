From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libreoffice,libreoffice-fresh: don't wrap on Darwin
Date: Fri, 25 Jan 2019 12:42:56 +0000
Message-ID: <54573.patch.14dd3655df2c@nixpkgs.nixlore.dev>
In-Reply-To: <54573@nixpkgs.nixlore.dev>
References: <54573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54573/commits/14dd3655df2c5ae9c49da29cca7e8bffd8cc0700
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper doesn't make sense on Darwin.
---
 pkgs/top-level/all-packages.nix | 34 +++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56ccae1b5573..5c21e223e2e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17959,7 +17959,7 @@ in
   librecad = callPackage ../applications/misc/librecad { };
 
   libreoffice = hiPrio libreoffice-still;
-  libreoffice-unwrapped = libreoffice.libreoffice;
+  libreoffice-unwrapped = libreoffice-still-unwrapped;
 
   libreoffice-args = {
     inherit (perlPackages) ArchiveZip IOCompress;
@@ -17981,20 +17981,26 @@ in
     };
   };
 
-  libreoffice-fresh = lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {
-    libreoffice = callPackage ../applications/office/libreoffice
-      (libreoffice-args // {
-      });
-  });
-  libreoffice-fresh-unwrapped = libreoffice-fresh.libreoffice;
+  libreoffice-fresh =
+    if stdenv.isDarwin
+    then libreoffice-fresh-unwrapped
+    else lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {
+      libreoffice = libreoffice-fresh-unwrapped;
+    });
+  libreoffice-fresh-unwrapped = callPackage ../applications/office/libreoffice
+    (libreoffice-args // {
+    });
 
-  libreoffice-still = lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {
-    libreoffice = callPackage ../applications/office/libreoffice/still.nix
-      (libreoffice-args // {
-          poppler = poppler_0_61;
-      });
-  });
-  libreoffice-still-unwrapped = libreoffice-still.libreoffice;
+  libreoffice-still =
+    if stdenv.isDarwin
+    then libreoffice-still-unwrapped
+    else lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {
+      libreoffice = libreoffice-still-unwrapped;
+    });
+  libreoffice-still-unwrapped = callPackage ../applications/office/libreoffice/still.nix
+    (libreoffice-args // {
+        poppler = poppler_0_61;
+    });
 
   libvmi = callPackage ../development/libraries/libvmi { };
 
