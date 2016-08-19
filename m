From: "silvester" <silvester@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dejadup init:34.2. doesn't compile due to missing libsecret apis in vala.
Date: Fri, 19 Aug 2016 09:55:17 +0000
Message-ID: <17844.patch.fb8baf948165@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844/commits/fb8baf948165c2de75ee615971e08774bea7a27e
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/dejadup/default.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/backup/dejadup/default.nix

diff --git a/pkgs/applications/backup/dejadup/default.nix b/pkgs/applications/backup/dejadup/default.nix
new file mode 100644
index 000000000000..4af1cdc4099a
--- /dev/null
+++ b/pkgs/applications/backup/dejadup/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, cmake, pkgconfig, vala, 
+  gettext, gnome3, libnotify, intltool, itstool, 
+  glib, gtk3, packagekit, libsecret, ... }:
+
+stdenv.mkDerivation rec {
+  name = "dejadup-${version}";
+  version = "34.2"; 
+
+  src = fetchurl {
+    url = "https://launchpad.net/deja-dup/34/34.2/+download/deja-dup-34.2.tar.xz";
+    sha256 = "ff30732f28233e2422d069f1769a725d4a39c91a279c3bf885c4162fd85818bb";
+  };
+
+  doCheck = true;
+  buildInputs = [ cmake pkgconfig vala gettext libnotify 
+                  gnome3.libpeas intltool itstool glib gtk3 
+                  packagekit libsecret ];
+
+  meta = {
+    description = "Déjà Dup is a simple backup tool. It hides the complexity of backing up the Right Way (encrypted, off-site, and regular) and uses duplicity as the backend.";
+    homepage = "https://launchpad.net/deja-dup";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ s1lvester ];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8421932c393d..3460d8a83c4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1299,6 +1299,8 @@ in
 
   ddrescue = callPackage ../tools/system/ddrescue { };
 
+  dejadup = callPackage ../applications/backup/dejadup { };
+
   deluge = pythonPackages.deluge;
 
   desktop_file_utils = callPackage ../tools/misc/desktop-file-utils { };
