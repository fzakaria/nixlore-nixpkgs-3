From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update default.nix
Date: Wed, 18 Jul 2018 02:35:54 +0000
Message-ID: <43710.patch.d9e9af25c5b3@nixpkgs.nixlore.dev>
In-Reply-To: <43710@nixpkgs.nixlore.dev>
References: <43710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43710/commits/d9e9af25c5b32671aab604f52649f6219be46c83
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index b13ba656a8a9..69d751a629ea 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -10,7 +10,6 @@
 
 assert aclSupport -> acl != null;
 assert selinuxSupport -> libselinux != null && libsepol != null;
-assert hostPlatform.libc != "msvcrt";
 
 with lib;
 
@@ -101,7 +100,7 @@ stdenv.mkDerivation rec {
 
     license = licenses.gpl3Plus;
 
-    platforms = platforms.all;
+    platforms = platforms.unix;
 
     maintainers = [ maintainers.eelco ];
   };
