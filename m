From: "Jussi Maki" <jussi.maki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ansible: Add maintainer
Date: Wed, 21 May 2014 07:43:53 +0000
Message-ID: <2711.patch.92d8001c255f@nixpkgs.nixlore.dev>
In-Reply-To: <2711@nixpkgs.nixlore.dev>
References: <2711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2711/commits/92d8001c255f6ab98365d0e60be4f13f6b014a7a
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                   | 1 +
 pkgs/tools/system/ansible/default.nix | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 80d0bed23dce..f49d8485ad10 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -98,4 +98,5 @@
   zef = "Zef Hemel <zef@zef.me>";
   zimbatm = "zimbatm <zimbatm@zimbatm.com>";
   zoomulator = "Kim Simmons <zoomulator@gmail.com>";
+  joamaki = "Jussi Maki <joamaki@gmail.com>";
 }
diff --git a/pkgs/tools/system/ansible/default.nix b/pkgs/tools/system/ansible/default.nix
index 4d12801b87ad..31d8bf40f51c 100644
--- a/pkgs/tools/system/ansible/default.nix
+++ b/pkgs/tools/system/ansible/default.nix
@@ -22,6 +22,8 @@ pythonPackages.buildPythonPackage rec {
   meta = {
     homepage = "http://www.ansible.com";
     description = "Ansible simple automation tool";
-    license = "GPLv3";
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.joamaki ];
+    platforms = stdenv.lib.platforms.linux; # Only tested on Linux
   };
 }
