From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] Add sxiv-1.0
Date: Tue, 09 Oct 2012 10:13:52 +0000
Message-ID: <142.patch.4fc2abae6239@nixpkgs.nixlore.dev>
In-Reply-To: <142@nixpkgs.nixlore.dev>
References: <142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142/commits/4fc2abae62395ace1ee25cd24087d513bf95703b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/sxiv/default.nix | 22 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/graphics/sxiv/default.nix

diff --git a/pkgs/applications/graphics/sxiv/default.nix b/pkgs/applications/graphics/sxiv/default.nix
new file mode 100644
index 000000000000..c15f1119995c
--- /dev/null
+++ b/pkgs/applications/graphics/sxiv/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl
+, imlib2, libX11
+}:
+
+stdenv.mkDerivation rec {
+  name = "sxiv-1.0";
+
+  src = fetchurl {
+    url = "https://github.com/downloads/muennich/sxiv/${name}.tar.gz";
+    sha256 = "0pw82d8dlm1zgax9vn3y24jcb024zqwyk90aqlyvsff1gffihjgs";
+  };
+
+  buildInputs = [ imlib2 libX11 ];
+
+  installPhase = "make PREFIX=$out install";
+
+  meta = {
+    homepage = "https://github.com/muennich/sxiv";
+    description = "Simple (or small or suckless) X Image Viewer";
+    licences = "GPL2";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01cca7470235..26ef9fb1cfe0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1523,6 +1523,7 @@ let
 
   sitecopy = callPackage ../tools/networking/sitecopy { };
 
+
   privoxy = callPackage ../tools/networking/privoxy {
     autoconf = autoconf213;
   };
@@ -7725,6 +7726,8 @@ let
   # linux only by now
   synergy = callPackage ../applications/misc/synergy { };
 
+  sxiv = callPackage ../applications/graphics/sxiv {};
+
   tabbed = callPackage ../applications/window-managers/tabbed { };
 
   tahoelafs = callPackage ../tools/networking/p2p/tahoe-lafs {
