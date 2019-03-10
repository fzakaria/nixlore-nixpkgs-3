From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zathura-cb: init at 0.1.8
Date: Sun, 10 Mar 2019 21:38:37 +0000
Message-ID: <57301.patch.4f468bf84b6b@nixpkgs.nixlore.dev>
In-Reply-To: <57301@nixpkgs.nixlore.dev>
References: <57301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57301/commits/4f468bf84b6b717c31914b8b366b333a2f2cd4aa
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/cb/default.nix | 27 +++++++++++++++++++
 pkgs/applications/misc/zathura/default.nix    |  7 +++--
 2 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/misc/zathura/cb/default.nix

diff --git a/pkgs/applications/misc/zathura/cb/default.nix b/pkgs/applications/misc/zathura/cb/default.nix
new file mode 100644
index 000000000000..73276b45f5dc
--- /dev/null
+++ b/pkgs/applications/misc/zathura/cb/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchurl, meson, ninja, pkgconfig, zathura_core, girara, libarchive, gettext }:
+
+stdenv.mkDerivation rec {
+  name = "zathura-cb-0.1.8";
+
+  src = fetchurl {
+    url = "https://pwmt.org/projects/zathura/plugins/download/${name}.tar.xz";
+    sha256 = "1i6cf0vks501cggwvfsl6qb7mdaf3sszdymphimfvnspw810faj5";
+  };
+
+  nativeBuildInputs = [ meson ninja pkgconfig gettext ];
+  buildInputs = [ libarchive zathura_core girara ];
+
+  PKG_CONFIG_ZATHURA_PLUGINDIR = "lib/zathura";
+
+  meta = with lib; {
+    homepage = https://pwmt.org/projects/zathura-cb/;
+    description = "A zathura CB plugin";
+    longDescription = ''
+      The zathura-cb plugin adds comic book support to zathura.
+      '';
+    license = licenses.zlib;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ geistesk ];
+  };
+}
+
diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
index 315df5639466..aa371b25804f 100644
--- a/pkgs/applications/misc/zathura/default.nix
+++ b/pkgs/applications/misc/zathura/default.nix
@@ -12,16 +12,19 @@ let
       inherit synctexSupport;
     };
 
-    zathura_pdf_poppler = callPackage ./pdf-poppler { };
+    zathura_cb = callPackage ./cb { };
+
+    zathura_djvu = callPackage ./djvu { };
 
     zathura_pdf_mupdf = callPackage ./pdf-mupdf { };
 
-    zathura_djvu = callPackage ./djvu { };
+    zathura_pdf_poppler = callPackage ./pdf-poppler { };
 
     zathura_ps = callPackage ./ps { };
 
     zathuraWrapper = callPackage ./wrapper.nix {
       plugins = [
+        zathura_cb
         zathura_djvu
         zathura_ps
         (if useMupdf then zathura_pdf_mupdf else zathura_pdf_poppler)
