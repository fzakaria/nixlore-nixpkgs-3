From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abcm2ps: init at 8.13.15
Date: Sun, 17 Sep 2017 17:40:34 +0000
Message-ID: <29502.patch.2dc0aeb21f39@nixpkgs.nixlore.dev>
In-Reply-To: <29502@nixpkgs.nixlore.dev>
References: <29502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29502/commits/2dc0aeb21f39a79ad92b970659e35893dced7251
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/abcm2ps/default.nix | 30 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/audio/abcm2ps/default.nix

diff --git a/pkgs/tools/audio/abcm2ps/default.nix b/pkgs/tools/audio/abcm2ps/default.nix
new file mode 100644
index 000000000000..6fad1f755aa9
--- /dev/null
+++ b/pkgs/tools/audio/abcm2ps/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, pkgconfig, which, freetype, pango }:
+
+stdenv.mkDerivation rec {
+  name = "abcm2ps-${version}";
+  version = "8.13.15";
+
+  src = fetchFromGitHub {
+    owner = "leesavide";
+    repo = "abcm2ps";
+    rev = "v${version}";
+    sha256 = "04j1s4ycd8siidj7xn7s0vwm5sj0qrhqr5qzpila2g8kjc4ldxml";
+  };
+
+  patchPhase = ''
+    chmod +x configure
+  '';
+
+  configureFlags = [
+    "--INSTALL=install"
+  ];
+
+  buildInputs = [ which pkgconfig freetype pango ];
+
+  meta = with stdenv.lib; {
+    homepage = http://moinejf.free.fr/;
+    license = licenses.gpl3;
+    description = "abcm2ps is a command line program which converts ABC to music sheet in PostScript or SVG format";
+    maintainers = [ maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bba55ce9fc2c..41221d4fdb8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -362,6 +362,8 @@ with pkgs;
 
   a2ps = callPackage ../tools/text/a2ps { };
 
+  abcm2ps = callPackage ../tools/audio/abcm2ps { };
+
   abcmidi = callPackage ../tools/audio/abcmidi { };
 
   abduco = callPackage ../tools/misc/abduco { };
