From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] espeak: add mbrola support
Date: Fri, 24 Aug 2018 12:33:07 +0000
Message-ID: <45580.patch.e29e87371dfb@nixpkgs.nixlore.dev>
In-Reply-To: <45580@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580/commits/e29e87371dfb3cae19476a894dca85f7ccdd35ad
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak-ng/default.nix | 14 ++++++++++--
 .../audio/espeak-ng/mbrola-paths.patch        | 22 +++++++++++++++++++
 2 files changed, 34 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/audio/espeak-ng/mbrola-paths.patch

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index f4160ff6f808..e478ab0f22e4 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -1,7 +1,8 @@
-{ stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkgconfig
+{ stdenv, lib, fetchFromGitHub, substituteAll, autoconf, automake, which, libtool, pkgconfig
 , ronn
 , pcaudiolibSupport ? true, pcaudiolib
-, sonicSupport ? true, sonic }:
+, sonicSupport ? true, sonic
+, mbrolaSupport ? false, mbrola ? null }:
 
 stdenv.mkDerivation rec {
   name = "espeak-ng-${version}";
@@ -14,6 +15,11 @@ stdenv.mkDerivation rec {
     sha256 = "17bbl3zi8214iaaj8kjnancjvmvizwybg3sg17qjq4mf5c6xfg2c";
   };
 
+  patches = lib.optional mbrolaSupport (substituteAll {
+    src = ./mbrola-paths.patch;
+    inherit mbrola;
+  });
+
   nativeBuildInputs = [ autoconf automake which libtool pkgconfig ronn ];
 
   buildInputs = lib.optional pcaudiolibSupport pcaudiolib
@@ -21,6 +27,10 @@ stdenv.mkDerivation rec {
 
   preConfigure = "./autogen.sh";
 
+  configureFlags = [
+    "--with-mbrola=${if mbrolaSupport then "yes" else "no"}"
+  ];
+
   postInstall = ''
     patchelf --set-rpath "$(patchelf --print-rpath $out/bin/espeak-ng)" $out/bin/speak-ng
   '';
diff --git a/pkgs/applications/audio/espeak-ng/mbrola-paths.patch b/pkgs/applications/audio/espeak-ng/mbrola-paths.patch
new file mode 100644
index 000000000000..2f6c61cca4ef
--- /dev/null
+++ b/pkgs/applications/audio/espeak-ng/mbrola-paths.patch
@@ -0,0 +1,22 @@
+--- a/src/libespeak-ng/mbrowrap.c
++++ b/src/libespeak-ng/mbrowrap.c
+@@ -205,7 +205,7 @@
+ 		signal(SIGTERM, SIG_IGN);
+ 
+ 		snprintf(charbuf, sizeof(charbuf), "%g", mbr_volume);
+-		execlp("mbrola", "mbrola", "-e", "-v", charbuf,
++		execlp("@mbrola@/bin/mbrola", "mbrola", "-e", "-v", charbuf,
+ 		       voice_path, "-", "-.wav", (char *)NULL);
+ 		/* if execution reaches this point then the exec() failed */
+ 		snprintf(mbr_errorbuf, sizeof(mbr_errorbuf),
+--- a/src/libespeak-ng/synth_mbrola.c
++++ b/src/libespeak-ng/synth_mbrola.c
+@@ -85,7 +85,7 @@
+ 	if (!load_MBR())
+ 		return ENS_MBROLA_NOT_FOUND;
+ 
+-	sprintf(path, "%s/mbrola/%s", path_home, mbrola_voice);
++	sprintf(path, "@mbrola@/share/mbrola/voices/%s/%s", mbrola_voice, mbrola_voice);
+ #ifdef PLATFORM_POSIX
+ 	// if not found, then also look in
+ 	//   usr/share/mbrola/xx, /usr/share/mbrola/xx/xx, /usr/share/mbrola/voices/xx
