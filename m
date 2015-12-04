From: "Peter Panaguiton" <paspanag@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added cwm to window managers
Date: Fri, 04 Dec 2015 05:34:51 +0000
Message-ID: <11449.patch.fc510b8737e1@nixpkgs.nixlore.dev>
In-Reply-To: <11449@nixpkgs.nixlore.dev>
References: <11449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11449/commits/fc510b8737e1c1f129eeea4466a1c52f0279ff0b
X-GitHub-Login: paspanag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/cwm/default.nix           | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/window-managers/cwm/default.nix

diff --git a/pkgs/applications/window-managers/cwm/default.nix b/pkgs/applications/window-managers/cwm/default.nix
new file mode 100644
index 000000000000..7a42374ea821
--- /dev/null
+++ b/pkgs/applications/window-managers/cwm/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, libX11, libXinerama, libXrandr, libXft, yacc, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "cwm-5.6";
+
+  src = fetchurl {
+    url = "https://github.com/chneukirchen/cwm/archive/v5.6.tar.gz";
+    sha256 = "0986i83i3pg23ffzrdb3h931vwh1rp64sqy5pa9hzk0n2yxj0qq0";
+  };
+
+  buildInputs = [ libX11 libXinerama libXrandr libXft yacc pkgconfig ];
+
+  prePatch = ''sed -i "s@/usr/local@$out@" Makefile'';
+
+  meta = with stdenv.lib; {
+    description = "a lightweight and efficient window manager for X11";
+    homepage = "https://github.com/chneukirchen/cwm";
+    maintainers = [];
+    license     = licenses.isc;
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c340d5e02e3b..f6f9d0957c3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11286,6 +11286,8 @@ let
 
   cvs2svn = callPackage ../applications/version-management/cvs2svn { };
 
+  cwm = callPackage ../applications/window-managers/cwm { };
+
   cyclone = callPackage ../applications/audio/pd-plugins/cyclone  { };
 
   d4x = callPackage ../applications/misc/d4x { };
