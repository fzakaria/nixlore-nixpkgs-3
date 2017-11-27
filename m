From: "Brian McKenna" <bmckenna@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peek: init at 1.2.0
Date: Mon, 27 Nov 2017 23:26:39 +0000
Message-ID: <32127.patch.a0c5d084c6e6@nixpkgs.nixlore.dev>
In-Reply-To: <32127@nixpkgs.nixlore.dev>
References: <32127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32127/commits/a0c5d084c6e66f0648604a55f7ccd068b1341721
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/peek/default.nix | 25 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/video/peek/default.nix

diff --git a/pkgs/applications/video/peek/default.nix b/pkgs/applications/video/peek/default.nix
new file mode 100644
index 000000000000..f195c2017f0d
--- /dev/null
+++ b/pkgs/applications/video/peek/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, gettext, vala, gtk3, wrapGAppsHook
+, gsettings_desktop_schemas }:
+
+stdenv.mkDerivation rec {
+  name = "peek-${version}";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "phw";
+    repo = "peek";
+    rev = version;
+    sha256 = "04sc6gfrqvnx288rmgsywpjx9l6jcfn2qdbwjcbdvx4wl3gna0qm";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig gettext wrapGAppsHook ];
+  buildInputs = [ vala gtk3 gsettings_desktop_schemas ];
+
+  meta = with stdenv.lib; {
+    homepage    = https://github.com/phw/peek;
+    description = "Simple animated GIF screen recorder with an easy to use interface";
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ puffnfresh ];
+    platforms   = with platforms; unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57a3b10ed06c..6f9ee4013a6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16183,6 +16183,8 @@ with pkgs;
     inherit (gst_all_1) gstreamer gst-plugins-base;
   };
 
+  peek = callPackage ../applications/video/peek { };
+
   pflask = callPackage ../os-specific/linux/pflask {};
 
   photoqt = libsForQt5.callPackage ../applications/graphics/photoqt { };
