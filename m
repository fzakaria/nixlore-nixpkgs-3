From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] Adding GPA, The GNU Privacy Assistant.
Date: Tue, 10 Mar 2015 04:57:09 +0000
Message-ID: <6736.patch.24a89c028a0d@nixpkgs.nixlore.dev>
In-Reply-To: <6736@nixpkgs.nixlore.dev>
References: <6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6736/commits/24a89c028a0d2988805b17f4c69c3f2b3a284b1f
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpa/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/misc/gpa/default.nix

diff --git a/pkgs/applications/misc/gpa/default.nix b/pkgs/applications/misc/gpa/default.nix
new file mode 100644
index 000000000000..707627ef8db4
--- /dev/null
+++ b/pkgs/applications/misc/gpa/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, intltool, pkgconfig, gtk, gpgme, libgpgerror, libassuan }:
+
+stdenv.mkDerivation rec {
+  
+  name = "gpa-0.9.7";
+
+  src = fetchurl {
+    url = "ftp://ftp.gnupg.org/gcrypt/gpa/${name}.tar.bz2";
+    sha256 = "1r8pnvfw66b2m9lhajlarbxx9172c1gzripdij01bawgbrhwp33y";
+  };
+
+  buildInputs = [ intltool pkgconfig gtk gpgme libgpgerror libassuan ];
+
+  meta = with stdenv.lib; {
+    description = "Graphical user interface for the GnuPG";
+    homepage = https://www.gnupg.org/related_software/gpa/;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2e61ce279e3..24bf5b4d1fe4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9623,6 +9623,8 @@ let
 
   google-musicmanager = callPackage ../applications/audio/google-musicmanager { };
 
+  gpa = callPackage ../applications/misc/gpa { };
+
   gpicview = callPackage ../applications/graphics/gpicview { };
 
   gqrx = callPackage ../applications/misc/gqrx { };
