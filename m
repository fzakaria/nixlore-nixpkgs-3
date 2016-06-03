From: "Christian Lask" <christian@hiberno.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabar: init at 0.4.0
Date: Fri, 03 Jun 2016 07:54:00 +0000
Message-ID: <15945.patch.b118c3622a6d@nixpkgs.nixlore.dev>
In-Reply-To: <15945@nixpkgs.nixlore.dev>
References: <15945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15945/commits/b118c3622a6d592162a6cc46bf53ca370f035f86
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/yabar/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/window-managers/yabar/default.nix

diff --git a/pkgs/applications/window-managers/yabar/default.nix b/pkgs/applications/window-managers/yabar/default.nix
new file mode 100644
index 000000000000..75fe02920560
--- /dev/null
+++ b/pkgs/applications/window-managers/yabar/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, cairo, gdk_pixbuf, libconfig, pango, pkgconfig, xcbutilwm }:
+
+let
+  version = "0.4.0";
+in
+
+stdenv.mkDerivation rec {
+  name = "yabar-${version}";
+
+  src = fetchFromGitHub {
+    owner = "geommer";
+    repo = "yabar";
+    rev = "746387f0112f9b7aa2e2e27b3d69cb2892d8c63b";
+    sha256 = "1nw9dar1caqln5fr0dqk7dg6naazbpfwwzxwlkxz42shsc3w30a6";
+  };
+
+  buildInputs = [ cairo gdk_pixbuf libconfig pango pkgconfig xcbutilwm ];
+
+  buildPhase = ''
+    substituteInPlace ./Makefile --replace "\$(shell git describe)" "${version}"
+    make DESTDIR=$out PREFIX=/
+  '';
+
+  installPhase = ''
+    make DESTDIR=$out PREFIX=/ install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A modern and lightweight status bar for X window managers";
+    homepage = "https://github.com/geommer/yabar";
+    maintainers = [ maintainers.hiberno ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1091807486be..dd688ee28ffe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14870,6 +14870,8 @@ in
 
   xzgv = callPackage ../applications/graphics/xzgv { };
 
+  yabar = callPackage ../applications/window-managers/yabar { };
+
   yate = callPackage ../applications/misc/yate { };
 
   inherit (gnome3) yelp;
