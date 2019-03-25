From: "SomeDer" <48731521+SomeDer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Remove duplicate colorls calls
Date: Mon, 25 Mar 2019 20:17:39 +0000
Message-ID: <58289.patch.63c2be8b8197@nixpkgs.nixlore.dev>
In-Reply-To: <58289@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289/commits/63c2be8b8197e7a1ae81e6452376ffdd708aabc1
X-GitHub-Login: SomeDer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52a72ab8457b..7caac4b3a3ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -747,7 +747,7 @@ in
   cozy = callPackage ../applications/audio/cozy-audiobooks { };
 
 
-  colorls = callPackage ../tools/misc/colorls {};
+  colorls = callPackage ../tools/misc/colorls { };
 
   ctrtool = callPackage ../tools/archivers/ctrtool { };
 
@@ -1368,8 +1368,6 @@ in
     xcbuildHook = xcbuild6Hook;
   };
 
-  colorls = callPackage ../tools/system/colorls { };
-
   compsize = callPackage ../os-specific/linux/compsize { };
 
   coturn = callPackage ../servers/coturn { };
