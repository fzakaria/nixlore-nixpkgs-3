From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] disable docs on darwin
Date: Thu, 28 Mar 2019 07:55:12 +0000
Message-ID: <58474.patch.e2b1fa63f907@nixpkgs.nixlore.dev>
In-Reply-To: <58474@nixpkgs.nixlore.dev>
References: <58474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58474/commits/e2b1fa63f907d7bc9d9eeba606f7947f901f6d1b
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pango/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 81183d756cce..9047328b4ca0 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -44,7 +44,7 @@ in stdenv.mkDerivation rec {
   ninjaFlags = [ "--verbose" ];
 
   mesonFlags = [
-    "-Denable_docs=true"
+    "-Denable_docs=${if stdenv.isDarwin then "false" else "true"}"
   ];
 
   enableParallelBuilding = true;
