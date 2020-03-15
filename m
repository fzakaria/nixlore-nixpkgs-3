From: "Kolby Crouch" <kjc.devel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Fix init
Date: Sun, 15 Mar 2020 05:57:09 +0000
Message-ID: <82633.patch.e68a4094d220@nixpkgs.nixlore.dev>
In-Reply-To: <82633@nixpkgs.nixlore.dev>
References: <82633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82633/commits/e68a4094d22010242e66493a1d5d49bc7e139f0c
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 5 -----
 pkgs/misc/emulators/retroarch/cores.nix   | 2 +-
 pkgs/misc/emulators/retroarch/default.nix | 2 +-
 3 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9a684309dc6a..5fc08c92e990 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3924,11 +3924,6 @@
     githubId = 13721712;
     name = "Konrad Langenberg";
   };
-  kolbycrouch = {
-    email = "kjc.devel@gmail.com";
-    github = "kolbycrouch";
-    name = "Kolby Crouch";
-  };
   konimex = {
     email = "herdiansyah@netc.eu";
     github = "konimex";
diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index 4062b39d7620..08f3032aef0a 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -479,7 +479,7 @@ in with stdenv.lib.licenses;
       sha256 = "1krr4lmdiv0d7bxk37fqz5y412znb5bmxapv9g7ci6fp87sr69jq";
     };
     description = "FMSX libretro port";
-    license = "Non-Commercial";
+    license = "Non-commercial";
   }).override {
     makefile = "Makefile";
     dontConfigure = true;
diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
index a04bc22194fd..0badccd036cc 100644
--- a/pkgs/misc/emulators/retroarch/default.nix
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -86,6 +86,6 @@ in stdenv.mkDerivation rec {
     description = "Multi-platform emulator frontend for libretro cores";
     license = licenses.gpl3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ MP2E edwtjo matthewbauer kolbycrouch ];
+    maintainers = with maintainers; [ MP2E edwtjo matthewbauer ];
   };
 }
