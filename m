From: "Brian McKenna" <bmckenna@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uvcdynctrl: init at 0.3.0
Date: Wed, 25 Oct 2017 21:47:54 +0000
Message-ID: <30806.patch.6a5074ccc0a7@nixpkgs.nixlore.dev>
In-Reply-To: <30806@nixpkgs.nixlore.dev>
References: <30806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30806/commits/6a5074ccc0a726f2d649a4f7c8a871f7c0e83b34
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/uvcdynctrl/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/os-specific/linux/uvcdynctrl/default.nix

diff --git a/pkgs/os-specific/linux/uvcdynctrl/default.nix b/pkgs/os-specific/linux/uvcdynctrl/default.nix
new file mode 100644
index 000000000000..36a8a50a5ce9
--- /dev/null
+++ b/pkgs/os-specific/linux/uvcdynctrl/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, libxml2 }:
+
+stdenv.mkDerivation rec {
+  version = "0.3.0";
+  name = "uvcdynctrl-${version}";
+
+  src = fetchFromGitHub {
+    owner = "cshorler";
+    repo = "webcam-tools";
+    rev = "bee2ef3c9e350fd859f08cd0e6745871e5f55cb9";
+    sha256 = "0s15xxgdx8lnka7vi8llbf6b0j4rhbjl6yp0qxaihysf890xj73s";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [ libxml2 ];
+
+  prePatch = ''
+    sed -i "s|/etc/udev|$out/etc/udev|g" uvcdynctrl/CMakeLists.txt
+    sed -i "s|/lib/udev|$out/lib/udev|g" uvcdynctrl/CMakeLists.txt
+  '';
+
+  meta = {
+    description = "A simple interface for devices supported by the linux UVC driver";
+    homepage = http://guvcview.sourceforge.net;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = [ stdenv.lib.maintainers.puffnfresh ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b89e59463bd8..fd42286d69f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17003,6 +17003,8 @@ with pkgs;
       else null;
   };
 
+  uvcdynctrl = callPackage ../os-specific/linux/uvcdynctrl { };
+
   vkeybd = callPackage ../applications/audio/vkeybd {};
 
   vlc = callPackage ../applications/video/vlc {
