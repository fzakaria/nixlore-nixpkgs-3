From: "Andy Tockman" <andy@tck.mn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qxw: init at 20190909
Date: Mon, 09 Mar 2020 19:32:21 +0000
Message-ID: <82175.patch.262e5b254b9d@nixpkgs.nixlore.dev>
In-Reply-To: <82175@nixpkgs.nixlore.dev>
References: <82175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82175/commits/262e5b254b9d3525be74efdf21a98bcc4ba76cdc
X-GitHub-Login: tckmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/qxw/default.nix | 31 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/editors/qxw/default.nix

diff --git a/pkgs/applications/editors/qxw/default.nix b/pkgs/applications/editors/qxw/default.nix
new file mode 100644
index 000000000000..7c5b6408ceae
--- /dev/null
+++ b/pkgs/applications/editors/qxw/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, pkg-config, gtk2, pcre }:
+
+let version = "20190909"; in stdenv.mkDerivation {
+  inherit version;
+  pname = "qxw";
+
+  src = fetchurl {
+    url = "https://www.quinapalus.com/qxw-${version}.tar.gz";
+    sha256 = "1w6f2c70lbdbi2dvh3rm463ai20fhfnnxf205kyyl46gz141kz48";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gtk2 pcre ];
+
+  makeFlags = [ "DESTDIR=$(out)" ];
+
+  patchPhase = ''
+    sed -i 's/ `dpkg-buildflags[^`]*`//g;
+            /mkdir -p/d;
+            s/cp -a/install -D/;
+            s,/usr/games,/bin,' Makefile
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A program to help create and publish crosswords";
+    homepage    = https://www.quinapalus.com/qxw.html;
+    license     = licenses.gpl2;
+    maintainers = [ maintainers.tckmn ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 340408715117..3164a3c9b957 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21324,6 +21324,8 @@ in
 
   qutebrowser = libsForQt5.callPackage ../applications/networking/browsers/qutebrowser { };
 
+  qxw = callPackage ../applications/editors/qxw {};
+
   rabbitvcs = callPackage ../applications/version-management/rabbitvcs {};
 
   rakarrack = callPackage ../applications/audio/rakarrack {
