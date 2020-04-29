From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] php: Set maintainer team as maintainers
Date: Wed, 29 Apr 2020 18:24:00 +0000
Message-ID: <86342.patch.6d5b0b13f336@nixpkgs.nixlore.dev>
In-Reply-To: <86342@nixpkgs.nixlore.dev>
References: <86342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86342/commits/6d5b0b13f3365c79b3857badfffbcf0141f5d2ea
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also passthrough the meta of the package to have description,
homepage, license, maintainers and other metadata passed through to
the commonly used attribute.
---
 pkgs/development/interpreters/php/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 4c79691f504c..e0aea60e2939 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -113,6 +113,7 @@ let
                   unwrapped = php;
                   tests = nixosTests.php;
                   inherit (php-packages) packages extensions;
+                  inherit (php) meta;
                 };
                 paths = [ php ];
                 postBuild = ''
@@ -246,7 +247,7 @@ let
             description = "An HTML-embedded scripting language";
             homepage = "https://www.php.net/";
             license = licenses.php301;
-            maintainers = with maintainers; [ globin etu ma27 ];
+            maintainers = teams.php.members;
             platforms = platforms.all;
             outputsToInstall = [ "out" "dev" ];
           };
