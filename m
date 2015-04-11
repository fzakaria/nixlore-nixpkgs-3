From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Gxemul: 0.4.6 -> 0.6.0.1
Date: Sat, 11 Apr 2015 18:38:54 +0000
Message-ID: <7323.patch.9ebba5fe0cd1@nixpkgs.nixlore.dev>
In-Reply-To: <7323@nixpkgs.nixlore.dev>
References: <7323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7323/commits/9ebba5fe0cd18400b7334f5ad4eb873221d71155
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/gxemul/default.nix | 49 ++++++++++++++++++++++++++
 pkgs/misc/gxemul/default.nix           | 38 --------------------
 pkgs/top-level/all-packages.nix        |  2 +-
 3 files changed, 50 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/misc/emulators/gxemul/default.nix
 delete mode 100644 pkgs/misc/gxemul/default.nix

diff --git a/pkgs/misc/emulators/gxemul/default.nix b/pkgs/misc/emulators/gxemul/default.nix
new file mode 100644
index 000000000000..1e4827942b95
--- /dev/null
+++ b/pkgs/misc/emulators/gxemul/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, composableDerivation, fetchurl }:
+
+let edf = composableDerivation.edf;
+    version = "0.6.0.1";
+    name = "gxemul-${version}";
+in
+
+composableDerivation.composableDerivation {} {
+  inherit name;
+
+  src = fetchurl {
+    url = "http://gavare.se/gxemul/src/${name}.tar.gz";
+    sha256 = "1afd9l0igyv7qgc0pn3rkdgrl5d0ywlyib0qhg4li23zilyq5407";
+  };
+
+  configurePhase = "./configure";
+
+  installPhase = "mkdir -p \$out/bin; cp gxemul \$out/bin;";
+
+  mergeAttrBy = { installPhase = a : b : "${a}\n${b}"; };
+
+  flags = {
+    doc   = { installPhase = "mkdir -p \$out/share/${name}; cp -r doc \$out/share/${name};"; implies = "man"; };
+    demos = { installPhase = "mkdir -p \$out/share/${name}; cp -r demos \$out/share/${name};"; };
+    man   = { installPhase = "cp -r ./man \$out/;";};
+  };
+
+  cfg = {
+    docSupport = true;
+    demosSupport = true;
+    manSupport = true;
+  };
+
+  meta = {
+    license = stdenv.lib.licenses.bsd3;
+    description = "Gavare's experimental emulator";
+    longDescription = ''
+      GXemul is a framework for full-system computer architecture
+      emulation. Several real machines have been implemented within the
+      framework, consisting of processors (ARM, MIPS, Motorola 88K,
+      PowerPC, and SuperH) and surrounding hardware components such as
+      framebuffers, interrupt controllers, busses, disk controllers,
+      and serial controllers. The emulation is working well enough to
+      allow several unmodified "guest" operating systems to run.
+    '';
+    homepage = http://gxemul.sourceforge.net/;
+  };
+
+}
diff --git a/pkgs/misc/gxemul/default.nix b/pkgs/misc/gxemul/default.nix
deleted file mode 100644
index 8538932339c0..000000000000
--- a/pkgs/misc/gxemul/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ stdenv, composableDerivation, fetchurl }:
-
-let edf = composableDerivation.edf;
-    name = "gxemul-0.4.6";
-in
-
-composableDerivation.composableDerivation {} {
-  inherit name;
-  
-  flags = {
-    doc   = { installPhase = "mkdir -p \$out/share/${name}; cp -r doc \$out/share/${name};"; implies = "man"; };
-    demos = { installPhase = "mkdir -p \$out/share/${name}; cp -r demos \$out/share/${name};"; };
-    man   = { installPhase = "cp -r ./man \$out/;";};
-  };
-
-  cfg = {
-    docSupport = true;
-    demosSupport = true;
-    manSupport = true;
-  };
-
-  installPhase = "mkdir -p \$out/bin; cp gxemul \$out/bin;";
-
-  src = fetchurl {
-    url = http://gavare.se/gxemul/src/gxemul-0.4.6.tar.gz;
-    sha256 = "0hf3gi6hfd2qr5090zimfiddcjgank2q6m7dfsr81wwpxfbhb2z3";
-  };
-
-  configurePhase = "./configure";
-
-  meta = {
-    license = stdenv.lib.licenses.bsd3;
-    description = "A Machine Emulator, mainly emulates MIPS, but supports other CPU types";
-    homepage = http://gxemul.sourceforge.net/;
-  };
-
-  mergeAttrBy = { installPhase = a : b : "${a}\n${b}"; };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a42490ccc9e3..ae93639f6f1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13710,7 +13710,7 @@ let
 
   guix = callPackage ../tools/package-management/guix { };
 
-  gxemul = callPackage ../misc/gxemul { };
+  gxemul = callPackage ../misc/emulators/gxemul { };
 
   hatari = callPackage ../misc/emulators/hatari { };
 
