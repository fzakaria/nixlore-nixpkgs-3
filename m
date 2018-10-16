From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] restore xenPackages, move xi a bit for alpha sort. Whoops!
Date: Tue, 16 Oct 2018 22:19:42 +0000
Message-ID: <48593.patch.e28ecc3b018b@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593/commits/e28ecc3b018be3fe3109ab27055db8b039878fd3
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c12846dd1999..9bef981c362f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19695,13 +19695,7 @@ with pkgs;
 
   xdotool = callPackage ../tools/X11/xdotool { };
 
-
-  inherit (callPackages ../applications/editors/xi { })
-    gxi
-    kod
-    xi-core
-    xi-gtk
-    xi-term;
+  xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
 
   xen = xenPackages.xen-vanilla;
   xen-slim = xenPackages.xen-slim;
@@ -19718,6 +19712,14 @@ with pkgs;
 
   xkbmon = callPackage ../applications/misc/xkbmon { };
 
+  inherit (callPackages ../applications/editors/xi { })
+    gxi
+    kod
+    xi-core
+    xi-gtk
+    xi-term;
+
+
   win-spice = callPackage ../applications/virtualization/driver/win-spice { };
   win-virtio = callPackage ../applications/virtualization/driver/win-virtio { };
   win-qemu = callPackage ../applications/virtualization/driver/win-qemu { };
