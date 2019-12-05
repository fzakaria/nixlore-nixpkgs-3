From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] phpPackages: move pkgs.makeWrapper to nativeBuildInputs
Date: Thu, 05 Dec 2019 07:19:52 +0000
Message-ID: <75033.patch.34a7d942d9ba@nixpkgs.nixlore.dev>
In-Reply-To: <75033@nixpkgs.nixlore.dev>
References: <75033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75033/commits/34a7d942d9ba7612cde1aea49e9d63bfaee5c90c
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 5a3898c20cc9..bb490a0197cc 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -56,7 +56,7 @@ let
     };
 
     phases = [ "installPhase" ];
-    buildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
 
     installPhase = ''
       mkdir -p $out/bin
@@ -84,7 +84,7 @@ let
 
     dontUnpack = true;
 
-    nativeBuildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
 
     installPhase = ''
       mkdir -p $out/bin
@@ -320,7 +320,7 @@ let
     };
 
     phases = [ "installPhase" ];
-    buildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
 
     installPhase = ''
       mkdir -p $out/bin
@@ -348,7 +348,8 @@ let
       sha256 = "16nv8yyk2z3l213dg067l6di4pigg5rd8yswr5xgd18jwbys2vnw";
     };
 
-    buildInputs = [ pkgs.makeWrapper composer box ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
+    buildInputs = [ composer box ];
 
     buildPhase = ''
       composer dump-autoload
@@ -396,7 +397,7 @@ let
     };
 
     phases = [ "installPhase" ];
-    nativeBuildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
 
     installPhase = ''
       mkdir -p $out/bin
@@ -423,7 +424,7 @@ let
     };
 
     phases = [ "installPhase" ];
-    buildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
 
     installPhase = ''
       mkdir -p $out/bin
@@ -450,7 +451,7 @@ let
     };
 
     phases = [ "installPhase" ];
-    nativeBuildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
 
     installPhase = ''
       mkdir -p $out/bin
@@ -545,7 +546,7 @@ let
     };
 
     phases = [ "installPhase" ];
-    nativeBuildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
 
     installPhase = ''
       mkdir -p $out/bin
@@ -571,7 +572,7 @@ let
     };
 
     phases = [ "installPhase" ];
-    nativeBuildInputs = [ pkgs.makeWrapper ];
+    nativeBuildInputs = with pkgs; [ makeWrapper ];
 
     installPhase = ''
       mkdir -p $out/bin
