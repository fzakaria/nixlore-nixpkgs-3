From: "GRBurst" <JuliusE89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xcwd: init at 2016-09-30
Date: Thu, 13 Jul 2017 00:31:16 +0000
Message-ID: <27345.patch.38eccc576eb2@nixpkgs.nixlore.dev>
In-Reply-To: <27345@nixpkgs.nixlore.dev>
References: <27345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27345/commits/38eccc576eb2e7d73af5bee2676c5707a5db6db4
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xcwd/default.nix | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/X11/xcwd/default.nix

diff --git a/pkgs/tools/X11/xcwd/default.nix b/pkgs/tools/X11/xcwd/default.nix
new file mode 100644
index 000000000000..40218c82c6ad
--- /dev/null
+++ b/pkgs/tools/X11/xcwd/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, libX11 }:
+
+stdenv.mkDerivation rec {
+  version = "2016-09-30";
+  name = "xcwd-${version}";
+
+  src = fetchFromGitHub {
+    owner   = "schischi";
+    repo    = "xcwd";
+    rev     = "3f0728b";
+    sha256  = "0lwfz6qg7fkiq86skp51vpav33yik22ps4dvr48asv3570skhlf9";
+  };
+
+
+  buildInputs = [ libX11 ];
+
+  makeFlags = "prefix=$(out)";
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    install xcwd "$out/bin"
+  '';
+
+  meta = {
+    description = "xcwd - X current working directory";
+    homepage = https://github.com/schischi/xcwd;
+    maintainers = [ stdenv.lib.maintainers.grburst ];
+    license = stdenv.lib.licenses.bsd3;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91ac16960cca..26a461426078 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4903,6 +4903,8 @@ with pkgs;
 
   xclip = callPackage ../tools/misc/xclip { };
 
+  xcwd = callPackage ../tools/X11/xcwd { };
+
   xtitle = callPackage ../tools/misc/xtitle { };
 
   xdelta = callPackage ../tools/compression/xdelta { };
