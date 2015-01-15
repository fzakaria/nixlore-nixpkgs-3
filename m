From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package: e
Date: Thu, 15 Jan 2015 22:01:44 +0000
Message-ID: <5793.patch.169c1f189a12@nixpkgs.nixlore.dev>
In-Reply-To: <5793@nixpkgs.nixlore.dev>
References: <5793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5793/commits/169c1f189a1278ebb7aaac0972dcb8fe43e53a48
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/e/default.nix   | 33 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/e/default.nix

diff --git a/pkgs/tools/misc/e/default.nix b/pkgs/tools/misc/e/default.nix
new file mode 100644
index 000000000000..9e33d409ea33
--- /dev/null
+++ b/pkgs/tools/misc/e/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl }:
+
+let
+  version = "0.02718";
+in
+stdenv.mkDerivation {
+  name = "e-${version}";
+  
+  src = fetchurl {
+    url = "http://www.sourcefiles.org/Productivity_Tools/Calculators/e-${version}.tar.gz";
+    sha256 = "1rxkb0wm136smdn0q359srvw0ppah06441rla7hy1h0k9n0bwawk";
+  };
+
+  buildInputs = [ stdenv ];
+
+  # These morons ship a binary in their tar.gz. What the hell?
+  buildPhase = ''
+    rm e
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp e $out/bin
+  '';
+
+  meta = {
+    homepage = "http://www.sourcefiles.org/Productivity_Tools/Calculators/e-0.02718.tar.gz.shtml";
+    description = "A full arithmetic expression evaluator";
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 895977fc4fa7..d15bead561b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9576,6 +9576,8 @@ let
 
   dzen2 = callPackage ../applications/window-managers/dzen2 { };
 
+  e = callPackage ../tools/misc/e { };
+
   eaglemode = callPackage ../applications/misc/eaglemode { };
 
   eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse { });
