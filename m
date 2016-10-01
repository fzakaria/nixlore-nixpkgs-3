From: "Francis St-Amour" <m_psyco2@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linenoise: init at git-2016-09-30
Date: Sat, 01 Oct 2016 04:11:00 +0000
Message-ID: <19117.patch.9d06c155e7df@nixpkgs.nixlore.dev>
In-Reply-To: <19117@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117/commits/9d06c155e7df48b072b0c61f49fb540edf920760
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linenoise: Fixed license, maintainers, name and version.

linenoise: use fetchFromGithub instead of fetchgit.

linenoise: remove explicit phases declaration.

linenoise: remove redundant use of stdenv.lib and lib (alias of ...)

linenoise: make the pkg-config version and nix-version match.
---
 lib/maintainers.nix                           |  1 +
 .../linenoise/create-pkg-config-file.sh       | 13 ++++++++
 .../libraries/linenoise/default.nix           | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 46 insertions(+)
 create mode 100755 pkgs/development/libraries/linenoise/create-pkg-config-file.sh
 create mode 100644 pkgs/development/libraries/linenoise/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 08d6c8a8a71a..88c93f687a0b 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -277,6 +277,7 @@
   mounium = "Katona László <muoniurn@gmail.com>";
   MP2E = "Cray Elliott <MP2E@archlinux.us>";
   mpscholten = "Marc Scholten <marc@mpscholten.de>";
+  mpsyco = "Francis St-Amour <fr.st-amour@gmail.com>";
   msackman = "Matthew Sackman <matthew@wellquite.org>";
   mschristiansen = "Mikkel Christiansen <mikkel@rheosystems.com>";
   msteen = "Matthijs Steen <emailmatthijs@gmail.com>";
diff --git a/pkgs/development/libraries/linenoise/create-pkg-config-file.sh b/pkgs/development/libraries/linenoise/create-pkg-config-file.sh
new file mode 100755
index 000000000000..cd4399f528e9
--- /dev/null
+++ b/pkgs/development/libraries/linenoise/create-pkg-config-file.sh
@@ -0,0 +1,13 @@
+cat <<EOF > linenoise.pc
+prefix=$out
+exec_prefix=\${prefix}
+libdir=\${exec_prefix}/lib
+includedir=\${prefix}/include
+
+Name: linenoise
+Description: A minimal, zero-config, BSD licensed, readline replacement.
+Requires: 
+Version: 1.0.10
+Cflags: -I\${includedir}/ \${prefix}/src/linenoise.c
+
+EOF
diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
new file mode 100644
index 000000000000..92611beefc6f
--- /dev/null
+++ b/pkgs/development/libraries/linenoise/default.nix
@@ -0,0 +1,30 @@
+  { stdenv, fetchFromGitHub }:
+
+  stdenv.mkDerivation rec {
+    name = "linenoise-${version}";
+    version = "1.0.10";  # Its version 1.0 plus 10 commits
+
+    src = fetchFromGitHub {
+      owner = "antirez";
+      repo = "linenoise";
+      rev = "c894b9e59f02203dbe4e2be657572cf88c4230c3";
+      sha256 = "0wasql7ph5g473zxhc2z47z3pjp42q0dsn4gpijwzbxawid71b4w";
+    };
+
+    buildPhase = ./create-pkg-config-file.sh;
+
+    installPhase = ''
+      mkdir -p $out/{lib/pkgconfig,src,include}
+      cp linenoise.c $out/src/
+      cp linenoise.h $out/include/
+      cp linenoise.pc $out/lib/pkgconfig/
+      '';
+
+    meta = {
+      homepage = https://github.com/antirez/linenoise;
+      description = "A minimal, zero-config, BSD licensed, readline replacement";
+      maintainers = with stdenv.lib.maintainers; [ mpsyco ];
+      platforms = stdenv.lib.platforms.unix;
+      license = stdenv.lib.licenses.free;
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91b8e3789969..cdb2d43ff20f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8245,6 +8245,8 @@ in
   lightning = callPackage ../development/libraries/lightning { };
 
   lightlocker = callPackage ../misc/screensavers/light-locker { };
+  
+  linenoise = callPackage ../development/libraries/linenoise { };
 
   lirc = callPackage ../development/libraries/lirc { };
 
