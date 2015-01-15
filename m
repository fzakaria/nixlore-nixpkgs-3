From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/30] orion: add GTK3 theme
Date: Thu, 15 Jan 2015 16:15:39 +0000
Message-ID: <5786.patch.8994b50ddae6@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786/commits/8994b50ddae66d0d4acfebeee6b4b434f74b3508
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/orion/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/misc/themes/orion/default.nix

diff --git a/pkgs/misc/themes/orion/default.nix b/pkgs/misc/themes/orion/default.nix
new file mode 100644
index 000000000000..a6d037c3c4fc
--- /dev/null
+++ b/pkgs/misc/themes/orion/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, gtk-engine-murrine }:
+
+stdenv.mkDerivation {
+  name = "orion-1.5";
+
+  src = fetchgit {
+    url = "https://github.com/shimmerproject/Orion.git";
+    rev = "refs/tags/v1.5";
+    sha256 = "995671990514a68192dc82ed51eaa6ab17c396950e1d8b7768c262027be6b05f";
+  };
+
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  phases = "$prePhases unpackPhase installPhase fixupPhase $postPhases";
+  installPhase = ''
+    mkdir -p $out/share/themes/orion
+    cp -r gtk-2.0 gtk-3.0 metacity-1 openbox-3 xfwm4 $out/share/themes/orion
+  '';
+
+  meta = {
+    homepage = https://github.com/shimmerproject/Orion;
+    license = stdenv.lib.licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91ecf6b97e41..bdb3baf0be10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12414,6 +12414,8 @@ let
     geoclue = geoclue2;
   };
 
+  orion = callPackage ../misc/themes/orion {};
+
   oxygen-gtk2 = callPackage ../misc/themes/gtk2/oxygen-gtk { };
 
   oxygen-gtk3 = callPackage ../misc/themes/gtk3/oxygen-gtk3 { };
