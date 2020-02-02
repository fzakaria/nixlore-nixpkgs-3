From: "Dmitry Kudriavtsev" <dkudriavtsev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vvvvvv: fix version and bump to 2020-02-02
Date: Sun, 02 Feb 2020 03:28:35 +0000
Message-ID: <79068.patch.02a8417275f4@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068/commits/02a8417275f41813030b60a05c632e318d1edf66
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vvvvvv/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
index 42b8c464e7f1..7ed24d1966cf 100644
--- a/pkgs/games/vvvvvv/default.nix
+++ b/pkgs/games/vvvvvv/default.nix
@@ -24,13 +24,13 @@ let
   flags = if fullGame then [] else [ "-DMAKEANDPLAY" ];
 in stdenv.mkDerivation rec {
   pname = "vvvvvv";
-  version = "2.3-git-2020-01-22";
+  version = "unstable-2020-02-02";
 
   src = fetchFromGitHub {
     owner = "TerryCavanagh";
     repo = "VVVVVV";
-    rev = "90cab340f123f1a355f638c47b677c6572a514b2";
-    sha256 = "1bq7kj33pw1dwsgh0s0pqayfyhpnbvpgw2c1w9scpl5l0hkhg44p";
+    rev = "4bc76416f551253452012d28e2bc049087e2be73";
+    sha256 = "1sc64f7sxf063bdgnkg23vc170chq2ix25gs836hyswx98iyg5ly";
   };
 
   CFLAGS = flags;
@@ -51,7 +51,7 @@ in stdenv.mkDerivation rec {
     description = "A retro-styled platform game";
     longDescription = ''
       VVVVVV is a platform game all about exploring one simple mechanical
-      idea - what if you reversed gravity instead of jumping? 
+      idea - what if you reversed gravity instead of jumping?
     '';
     homepage = "https://thelettervsixtim.es";
     license = if fullGame then licenses.unfree else licenses.unfreeRedistributable;
