From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package 'xml2'.
Date: Tue, 18 Nov 2014 21:17:19 +0000
Message-ID: <5040.patch.c6d4881a42ad@nixpkgs.nixlore.dev>
In-Reply-To: <5040@nixpkgs.nixlore.dev>
References: <5040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5040/commits/c6d4881a42adeb63bd07379ff90d3876196029c0
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/xml/xml2/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/text/xml/xml2/default.nix

diff --git a/pkgs/tools/text/xml/xml2/default.nix b/pkgs/tools/text/xml/xml2/default.nix
new file mode 100644
index 000000000000..89d56e030e07
--- /dev/null
+++ b/pkgs/tools/text/xml/xml2/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, pkgconfig, libxml2 }:
+
+stdenv.mkDerivation rec {
+  name = "xml2-0.5";
+
+  src = fetchurl {
+    url = "http://download.ofb.net/gale/${name}.tar.gz";
+    sha256 = "01cps980m99y99cnmvydihga9zh3pvdsqag2fi1n6k2x7rfkl873";
+  };
+
+  buildInputs = [ pkgconfig libxml2 ];
+
+  meta = with stdenv.lib; {
+    homepage = http://ofb.net/~egnor/xml2/;
+    description = "Tools for command line processing of XML, HTML, and CSV";
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.rycee ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2510867688f1..e4e0fad4ed5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2791,6 +2791,8 @@ let
 
   xfsprogs = callPackage ../tools/filesystems/xfsprogs { };
 
+  xml2 = callPackage ../tools/text/xml/xml2 { };
+
   xmlroff = callPackage ../tools/typesetting/xmlroff {
     inherit (gnome) libgnomeprint;
   };
