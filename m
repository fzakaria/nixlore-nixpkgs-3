From: "Ruben Maher" <ruben@maher.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eot_utilities: change platforms to unix
Date: Wed, 25 Jul 2018 02:14:16 +0000
Message-ID: <44071.patch.0438900c7a3f@nixpkgs.nixlore.dev>
In-Reply-To: <44071@nixpkgs.nixlore.dev>
References: <44071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44071/commits/0438900c7a3f138df81a68a8228375db5884671f
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works on Darwin too.
---
 pkgs/tools/misc/eot-utilities/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/eot-utilities/default.nix b/pkgs/tools/misc/eot-utilities/default.nix
index b44159be8ce8..b9efead27988 100644
--- a/pkgs/tools/misc/eot-utilities/default.nix
+++ b/pkgs/tools/misc/eot-utilities/default.nix
@@ -17,6 +17,6 @@ stdenv.mkDerivation rec {
     description = "Create Embedded Open Type from OpenType or TrueType font";
     license = stdenv.lib.licenses.w3c;
     maintainers = with stdenv.lib.maintainers; [ leenaars ];
-    platforms = with stdenv.lib.platforms; linux; 
+    platforms = with stdenv.lib.platforms; unix;
   };
 }
