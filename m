From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] venom: initial expression
Date: Wed, 11 Jun 2014 16:13:44 +0000
Message-ID: <2903.patch.be72c3e25938@nixpkgs.nixlore.dev>
In-Reply-To: <2903@nixpkgs.nixlore.dev>
References: <2903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2903/commits/be72c3e259383febdbeb224de69fdd10ede5dda3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/venom/default.nix | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/networking/venom/default.nix

diff --git a/pkgs/applications/networking/venom/default.nix b/pkgs/applications/networking/venom/default.nix
new file mode 100644
index 000000000000..0be6e133dbf8
--- /dev/null
+++ b/pkgs/applications/networking/venom/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, cmake, vala, pkgconfig, gtk3, gnome3, sqlite, json_glib, libtoxcore }:
+
+let
+  date = "20140605";
+  version = "91b1f357";
+in
+stdenv.mkDerivation rec {
+  name = "venom-${date}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/naxuroqa/Venom/tarball/${version}";
+    name = "${name}.tar.gz";
+    sha256 = "1fsg6yqjnh199vqwipvcshr8wqw49xpc0l1ramhpf80xaci08v3b";
+  };
+
+  buildInputs = [ cmake vala pkgconfig gtk3 gnome3.libgee sqlite json_glib libtoxcore ];
+
+  meta = {
+    description = "Vala/Gtk+ graphical user interface for Tox";
+    homepage = https://github.com/naxuroqa/Venom;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.emery ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0cc88c208e0..9c50c61d19e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11165,6 +11165,8 @@ let
 
   patoline = PatolineEnv ocamlPackages_4_00_1;
 
+  venom = callPackage ../applications/networking/venom { };
+
   znc = callPackage ../applications/networking/znc { };
 
   zncModules = recurseIntoAttrs (
