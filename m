From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] x11idle: fix various issues
Date: Sun, 02 Jul 2017 19:50:33 +0000
Message-ID: <27062.patch.a40e8f5f3ac8@nixpkgs.nixlore.dev>
In-Reply-To: <27062@nixpkgs.nixlore.dev>
References: <27062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27062/commits/a40e8f5f3ac8957109f2a190e99a27eb8359973a
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/x11idle/default.nix | 50 ++++++++++++++++++-----------
 pkgs/top-level/all-packages.nix     |  4 ++-
 2 files changed, 35 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
index 014b966b436c..5876cfb6b74a 100644
--- a/pkgs/tools/misc/x11idle/default.nix
+++ b/pkgs/tools/misc/x11idle/default.nix
@@ -1,19 +1,33 @@
-{ stdenv, xlibs, fetchgit }:
+{ stdenv, xlibs, fetchgit, libXScrnSaver, libX11 }:
 
-stdenv.mkDerivation { name = "x11idle";
-      src = fetchgit{ url = "git://orgmode.org/org-mode.git";
-                      rev = "fbd865941f3105f689f78bf053bb3b353b9b8a23";
-                      sha256 = "0ma3m48f4s38xln0gl1ww9i5x28ij0ipxc94kx5h2931zy7lqzvz"; };
-      installPhase = "mkdir -p $out/bin; gcc -lXss -lX11 $src/contrib/scripts/x11idle.c -o $out/bin/x11idle";
-      unpackPhase = ":";
-      buildInputs = [ xlibs.libXScrnSaver xlibs.libX11 ];
-      meta = {
-           description = "Compute consecutive idle time for current X11 session with millisecond resolution";
-           longDescription = ''
-             Idle time passes when the user does not act, i.e. when the user doesn't move the mouse or use the keyboard.
-           '';
-           homepage = "http://orgmode.org/";
-           license = stdenv.lib.licenses.free;
-           platforms = stdenv.lib.platforms.linux;
-           maintainers = [ stdenv.lib.maintainers.swflint ];
-      }; }
+stdenv.mkDerivation {
+  name = "x11idle-unstable-2017-07-01";
+
+  src = fetchgit {
+    url = "git://orgmode.org/org-mode.git";
+    rev = "fbd865941f3105f689f78bf053bb3b353b9b8a23";
+    sha256 = "0ma3m48f4s38xln0gl1ww9i5x28ij0ipxc94kx5h2931zy7lqzvz";
+  };
+
+  buildInputs = [ libXScrnSaver libX11 ];
+
+  unpackPhase = ":";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    gcc -lXss -lX11 $src/contrib/scripts/x11idle.c -o $out/bin/x11idle
+  '';
+
+  meta = with stdenv.lib; {
+    description = ''
+      Compute consecutive idle time for current X11 session with millisecond resolution
+    '';
+    longDescription = ''
+      Idle time passes when the user does not act, i.e. when the user doesn't move the mouse or use the keyboard.
+    '';
+    homepage = "http://orgmode.org/";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.swflint ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3b82b4be0ae..85f9fc0bf78e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13217,7 +13217,7 @@ with pkgs;
   audio-recorder = callPackage ../applications/audio/audio-recorder { };
 
   autotrace = callPackage ../applications/graphics/autotrace {};
-  
+
   milkytracker = callPackage ../applications/audio/milkytracker { };
 
   schismtracker = callPackage ../applications/audio/schismtracker { };
@@ -18878,6 +18878,8 @@ with pkgs;
     wxGTK = wxGTK30;
   };
 
+  x11idle = callPackage ../tools/misc/x11idle {};
+
   x2x = callPackage ../tools/X11/x2x { };
 
   xboxdrv = callPackage ../misc/drivers/xboxdrv { };
