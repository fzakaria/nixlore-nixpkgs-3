From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix license
Date: Sun, 22 Jan 2017 20:26:32 +0000
Message-ID: <22036.patch.add9f1df6f18@nixpkgs.nixlore.dev>
In-Reply-To: <22036@nixpkgs.nixlore.dev>
References: <22036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22036/commits/add9f1df6f18b3c80ef35dec4ee18778fb5287a0
X-GitHub-Login: alistairbill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/neofetch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
index 01c79a7e4da8..0e992f49c7a2 100644
--- a/pkgs/tools/misc/neofetch/default.nix
+++ b/pkgs/tools/misc/neofetch/default.nix
@@ -23,11 +23,11 @@ stdenv.mkDerivation rec {
     "PREFIX="
   ];
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "A fast, highly customizable system info script";
     homepage = https://github.com/dylanaraps/neofetch;
-    license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.all;
+    license = licenses.mit;
+    platforms = platforms.all;
     maintainers = with maintainers; [ alibabzo ];
   };
 }
