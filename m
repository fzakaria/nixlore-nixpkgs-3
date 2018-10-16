From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] xi-gtk: init at 2018-07-30
Date: Tue, 16 Oct 2018 22:19:41 +0000
Message-ID: <48593.patch.272a32284cf9@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593/commits/272a32284cf99a839101c3d39415c2387b4e6770
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/xi/default.nix      |  1 +
 .../editors/xi/xi-gtk/default.nix             | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/editors/xi/xi-gtk/default.nix

diff --git a/pkgs/applications/editors/xi/default.nix b/pkgs/applications/editors/xi/default.nix
index 6c6dddfe62c5..165a7910b434 100644
--- a/pkgs/applications/editors/xi/default.nix
+++ b/pkgs/applications/editors/xi/default.nix
@@ -36,6 +36,7 @@ let
 
     gxi = callPackage ./gxi { };
     kod = callPackage ./kod { };
+    xi-gtk = callPackage ./xi-gtk { };
     xi-term = callPackage ./xi-term { };
   };
 in self
diff --git a/pkgs/applications/editors/xi/xi-gtk/default.nix b/pkgs/applications/editors/xi/xi-gtk/default.nix
new file mode 100644
index 000000000000..9653e8b58ac7
--- /dev/null
+++ b/pkgs/applications/editors/xi/xi-gtk/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, meson, ninja, pkgconfig, gtk3, json-glib, vala, wrapGAppsHook, wrapXiFrontendHook }:
+
+stdenv.mkDerivation rec {
+  name = "xi-gtk-${version}";
+  version = "2018-07-30";
+  
+  src = fetchFromGitHub {
+    owner = "eyelash";
+    repo = "xi-gtk";
+    rev = "50fff217df29e5da82aaaf196d92009757ffb571";
+    sha256 = "13r3i0z7j4jlv3n56nj76bx63zy9wh939j1rgjw1snw4q7v7s9x3";
+  };
+
+  nativeBuildInputs = [ meson ninja pkgconfig ];
+
+  buildInputs = [
+    gtk3 json-glib vala
+    wrapGAppsHook
+    wrapXiFrontendHook
+  ];
+
+  postInstall = "wrapXiFrontend $out/bin/*";
+
+  meta = with stdenv.lib; {
+    description = "A GTK+ front-end for the Xi editor";
+    homepage = https://github.com/eyelash/xi-gtk;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dtzWill ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1498f3be1460..c12846dd1999 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19700,6 +19700,7 @@ with pkgs;
     gxi
     kod
     xi-core
+    xi-gtk
     xi-term;
 
   xen = xenPackages.xen-vanilla;
