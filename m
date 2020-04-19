From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] php: Set maintainer team as maintainers
Date: Sun, 19 Apr 2020 19:01:56 +0000
Message-ID: <85575.patch.d3605d66eda9@nixpkgs.nixlore.dev>
In-Reply-To: <85575@nixpkgs.nixlore.dev>
References: <85575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85575/commits/d3605d66eda9cfcfd4b6c6181869eeffe60162ef
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also passthrough the meta of the package to have description,
homepage, license, maintainers and other metadata passed through to
the commonly used attribute.
---
 pkgs/development/interpreters/php/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 1d6576b383cd..2dada0082e28 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -138,9 +138,9 @@ let
 
     meta = with stdenv.lib; {
       description = "An HTML-embedded scripting language";
-      homepage = "https://www.php.net/";
+      homepage = "https://www.php.net";
       license = licenses.php301;
-      maintainers = with maintainers; [ globin etu ma27 ];
+      maintainers = teams.php.members;
       platforms = platforms.all;
       outputsToInstall = [ "out" "dev" ];
     };
@@ -194,6 +194,7 @@ let
             passthru = {
               inherit buildEnv withExtensions enabledExtensions;
               inherit (php-packages) packages extensions;
+              inherit (php) meta;
             };
             paths = [ php ];
             postBuild = ''
