From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add some darwin testing
Date: Thu, 28 Mar 2019 07:55:11 +0000
Message-ID: <58474.patch.06c1eaa8790a@nixpkgs.nixlore.dev>
In-Reply-To: <58474@nixpkgs.nixlore.dev>
References: <58474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58474/commits/06c1eaa8790ac8a79045971ee22b303ef9be2dcc
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pango/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 6fbae1fa3c34..81183d756cce 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -41,6 +41,8 @@ in stdenv.mkDerivation rec {
     })
   ];
 
+  ninjaFlags = [ "--verbose" ];
+
   mesonFlags = [
     "-Denable_docs=true"
   ];
@@ -75,6 +77,6 @@ in stdenv.mkDerivation rec {
     license = licenses.lgpl2Plus;
 
     maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.darwin;
   };
 }
