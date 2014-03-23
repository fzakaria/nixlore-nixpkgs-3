From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] A minor fix to maintainers field for some packages (aegisub,mpv,8086tiny and bochs)
Date: Sun, 23 Mar 2014 16:26:12 +0000
Message-ID: <2011.patch.e48ae6a0794c@nixpkgs.nixlore.dev>
In-Reply-To: <2011@nixpkgs.nixlore.dev>
References: <2011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2011/commits/e48ae6a0794c5fbcfb5cdfcac31a1c23ee4548d7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/aegisub/default.nix           | 2 +-
 pkgs/applications/video/mpv/default.nix               | 2 +-
 pkgs/applications/virtualization/8086tiny/default.nix | 4 +++-
 pkgs/applications/virtualization/bochs/default.nix    | 2 +-
 4 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
index fa17fb5ffd2c..af3f6f79942a 100644
--- a/pkgs/applications/video/aegisub/default.nix
+++ b/pkgs/applications/video/aegisub/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
               # The Aegisub sources are itself BSD/ISC, 
               # but they are linked against GPL'd softwares
               # - so the resulting program will be GPL
-    maintainers = [ maintainers.AndersonTorres ];
+    maintainers = [ stdenv.lib.maintainers.AndersonTorres ];
     platforms = stdenv.lib.platforms.linux;
 
   };
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 2ffefa35898f..693f367a1692 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://mpv.io";
     license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = [ maintainers.AndersonTorres ];
+    maintainers = [ stdenv.lib.maintainers.AndersonTorres ];
     platforms = stdenv.lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/virtualization/8086tiny/default.nix b/pkgs/applications/virtualization/8086tiny/default.nix
index ca93a1bfd7c6..1802ed74db91 100644
--- a/pkgs/applications/virtualization/8086tiny/default.nix
+++ b/pkgs/applications/virtualization/8086tiny/default.nix
@@ -32,7 +32,9 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://www.megalith.co.uk/8086tiny/index.html;
     license = stdenv.lib.licenses.mit;
-    maintainers = [ maintainers.AndersonTorres ];
+    maintainers = [ stdenv.lib.maintainers.AndersonTorres ];
     platforms = stdenv.lib.platforms.linux;
   };
 }
+
+# TODO: add support for a locally made BIOS
\ No newline at end of file
diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
index 7b49bb8220da..eaa7a4ad0542 100644
--- a/pkgs/applications/virtualization/bochs/default.nix
+++ b/pkgs/applications/virtualization/bochs/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://bochs.sourceforge.net/;
     license = stdenv.lib.licenses.lgpl2Plus;
-    maintainers = [ maintainers.AndersonTorres ];
+    maintainers = [ stdenv.lib.maintainers.AndersonTorres ];
     platforms = stdenv.lib.platforms.linux;
   };
 }
