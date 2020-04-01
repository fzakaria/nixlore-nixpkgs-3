From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] syncthing: 1.4.2 -> 1.5.0
Date: Wed, 01 Apr 2020 12:37:58 +0000
Message-ID: <83974.patch.d7a04e5ef81f@nixpkgs.nixlore.dev>
In-Reply-To: <83974@nixpkgs.nixlore.dev>
References: <83974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83974/commits/d7a04e5ef81fff3dc896220ec49d3072d526ca91
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 79e6e3a480d4..a78953c136c4 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -3,7 +3,7 @@
 let
   common = { stname, target, postInstall ? "" }:
     buildGoModule rec {
-      version = "1.4.2";
+      version = "1.5.0";
       name = "${stname}-${version}";
       outputs = [ "out" "icons" ];
 
@@ -11,10 +11,10 @@ let
         owner  = "syncthing";
         repo   = "syncthing";
         rev    = "v${version}";
-        sha256 = "0pfzpbdir2agwsyfjh1rxlyyd225xmyrr4k2g4vlg5r12kpcjwya";
+        sha256 = "sha256-8s4OLG5QgEneT8HSkWPpJDDaJTXD7+1anKalvF0Ow3s=";
       };
 
-      modSha256 = "0qjhb55nd8mlnswbk8bgl2sb9angmv8fnympmmyqj1dqa7lcs87z";
+      modSha256 = "sha256-AbOkuC6ZZdSvYzoowOKpVf7+zDz8zNlTJlmehmmnR+8=";
 
       patches = [
         ./add-stcli-target.patch
@@ -50,7 +50,13 @@ let
         homepage = "https://www.syncthing.net/";
         description = "Open Source Continuous File Synchronization";
         license = licenses.mpl20;
-        maintainers = with maintainers; [ pshendry joko peterhoeg andrew-d ];
+        maintainers = with maintainers; [
+          pshendry
+          joko
+          peterhoeg
+          andrew-d
+          ehmry
+        ];
         platforms = platforms.unix;
       };
     };
