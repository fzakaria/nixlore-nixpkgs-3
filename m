From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 3dfsb: mark as broken, remove self from maintainers
Date: Fri, 15 Jan 2016 02:59:07 +0000
Message-ID: <12397.patch.82abca9c9bac@nixpkgs.nixlore.dev>
In-Reply-To: <12397@nixpkgs.nixlore.dev>
References: <12397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12397/commits/82abca9c9baca4c7e52d75721b72ad53a0589619
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/3dfsb/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/3dfsb/default.nix b/pkgs/applications/misc/3dfsb/default.nix
index fe173b21b571..36f3b17a0a31 100644
--- a/pkgs/applications/misc/3dfsb/default.nix
+++ b/pkgs/applications/misc/3dfsb/default.nix
@@ -4,12 +4,14 @@
 stdenv.mkDerivation {
   name = "3dfsb-1.0";
 
+  broken = true; # segfaults as of this commit
+
   meta = with stdenv.lib; {
     description = "3D File System Browser - cleaned up and improved fork of the old tdfsb which runs on GNU/Linux and should also run on BeOS/Haiku and FreeBSD";
     homepage = "https://github.com/tomvanbraeckel/3dfsb";
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ eduarrrd ];
+    maintainers = with maintainers; [ ];
   };
 
   src = fetchgit {
