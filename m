From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pkgsStatic: Add warning saying this is a provisional backport
Date: Thu, 13 Dec 2018 19:24:23 +0000
Message-ID: <51957.patch.3c1049fbefb3@nixpkgs.nixlore.dev>
In-Reply-To: <51957@nixpkgs.nixlore.dev>
References: <51957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51957/commits/3c1049fbefb33aeb3a72905710f647bf92fa5b44
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 69c871143189..37123bf92184 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -163,7 +163,7 @@ let
 
     # Fully static packages.
     # Currently uses Musl on Linux (couldn’t get static glibc to work).
-    pkgsStatic = nixpkgsFun ({
+    pkgsStatic = lib.warn "This a provisional API backported from master for convenience." (nixpkgsFun ({
       crossOverlays = [ (import ./static.nix) ];
     } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
       crossSystem = {
@@ -176,7 +176,7 @@ let
             or lib.systems.parse.abis.musl;
         };
       };
-    });
+    }));
   };
 
   # The complete chain of package set builders, applied from top to bottom.
