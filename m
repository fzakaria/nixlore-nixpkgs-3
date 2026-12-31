From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk3-x11: migrate wrapper to by-name
Date: Thu, 31 Dec 2026 15:24:24 +0000
Message-ID: <609866.patch.cba44de35cfb@nixpkgs.nixlore.dev>
In-Reply-To: <609866@nixpkgs.nixlore.dev>
References: <609866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609866/commits/cba44de35cfbb95727f2b45a74568d8914bb54cb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk3-x11/package.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix      | 10 ----------
 2 files changed, 15 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtk3-x11/package.nix

diff --git a/pkgs/by-name/gt/gtk3-x11/package.nix b/pkgs/by-name/gt/gtk3-x11/package.nix
new file mode 100644
index 000000000000..3fdb9f923aa9
--- /dev/null
+++ b/pkgs/by-name/gt/gtk3-x11/package.nix
@@ -0,0 +1,15 @@
+{
+  gtk3,
+  cairo,
+  pango,
+}:
+
+# On darwin gtk uses cocoa by default instead of x11.
+gtk3.override {
+  cairo = cairo.override { x11Support = true; };
+  pango = pango.override {
+    cairo = cairo.override { x11Support = true; };
+    x11Support = true;
+  };
+  x11Support = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c1e7a295295..adbd45582a8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5245,16 +5245,6 @@ with pkgs;
     gdktarget = "x11";
   };
 
-  # On darwin gtk uses cocoa by default instead of x11.
-  gtk3-x11 = gtk3.override {
-    cairo = cairo.override { x11Support = true; };
-    pango = pango.override {
-      cairo = cairo.override { x11Support = true; };
-      x11Support = true;
-    };
-    x11Support = true;
-  };
-
   gtk-mac-integration-gtk2 = gtk-mac-integration.override {
     gtk = gtk2;
   };
