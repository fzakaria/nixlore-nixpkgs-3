From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hackrf: new package
Date: Fri, 08 May 2015 15:35:54 +0000
Message-ID: <7762.patch.816cca89b6ac@nixpkgs.nixlore.dev>
In-Reply-To: <7762@nixpkgs.nixlore.dev>
References: <7762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7762/commits/816cca89b6ac4afa8efde593f71f357a39e3981a
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hackrf/default.nix | 28 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/hackrf/default.nix

diff --git a/pkgs/applications/misc/hackrf/default.nix b/pkgs/applications/misc/hackrf/default.nix
new file mode 100644
index 000000000000..806392f717fc
--- /dev/null
+++ b/pkgs/applications/misc/hackrf/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchgit, cmake, pkgconfig, libusb }:
+
+stdenv.mkDerivation rec {
+  name = "hackrf-${version}";
+  version = "2014.08.1";
+
+  src = fetchgit {
+    url = "git://github.com/mossmann/hackrf";
+    rev = "refs/tags/v${version}";
+    sha256 = "1f3mmzyn6qqbl02h6dkz0zybppihqgpdxjgqmkb1pn3i0d98ydb3";
+  };
+
+  buildInputs = [
+    cmake pkgconfig libusb
+  ];
+  
+  preConfigure = ''
+    cd host  
+  '';
+  
+  meta = with stdenv.lib; {
+    description = "An open source SDR platform";
+    homepage = http://greatscottgadgets.com/hackrf/;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.sjmackenzie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc8bb30aaabf..d1b2b61fdd0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11078,6 +11078,8 @@ let
 
   guvcview = callPackage ../os-specific/linux/guvcview { };
 
+  hackrf = callPackage ../applications/misc/hackrf { };
+
   hello = callPackage ../applications/misc/hello/ex-2 { };
 
   helmholtz = callPackage ../applications/audio/pd-plugins/helmholtz { };
