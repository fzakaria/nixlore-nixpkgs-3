From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add expression for flpsed
Date: Mon, 12 Aug 2013 12:19:02 +0000
Message-ID: <825.patch.8818d00843d1@nixpkgs.nixlore.dev>
In-Reply-To: <825@nixpkgs.nixlore.dev>
References: <825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/825/commits/8818d00843d1032a0fe2683c299337bb4a9a1595
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/flpsed/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/editors/flpsed/default.nix

diff --git a/pkgs/applications/editors/flpsed/default.nix b/pkgs/applications/editors/flpsed/default.nix
new file mode 100644
index 000000000000..7c68e897f3d3
--- /dev/null
+++ b/pkgs/applications/editors/flpsed/default.nix
@@ -0,0 +1,18 @@
+{stdenv, fetchurl, fltk13, ghostscript}:
+
+stdenv.mkDerivation {
+  name = "flpsed-0.7.0";
+
+  src = fetchurl {
+    url = "http://www.ecademix.com/JohannesHofmann/flpsed-0.7.0.tar.gz";
+    sha1 = "7966fd3b6fb3aa2a376386533ed4421ebb66ad62";
+  };
+
+  buildInputs = [ stdenv fltk13 ghostscript ];
+
+  meta = {
+    description = "A WYSIWYG PostScript annotator.";
+    license = "GPL";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index effaf77680c3..32a09c41c21d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -825,6 +825,8 @@ let
   finger_bsd = callPackage ../tools/networking/bsd-finger { };
 
   fio = callPackage ../tools/system/fio { };
+  
+  flpsed = callPackage ../applications/editors/flpsed { };
 
   flvstreamer = callPackage ../tools/networking/flvstreamer { };
 
