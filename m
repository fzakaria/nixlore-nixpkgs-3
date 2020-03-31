From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] php: passthru .dev output as well
Date: Tue, 31 Mar 2020 20:32:10 +0000
Message-ID: <83896.patch.1b69056e4626@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896/commits/1b69056e4626fd95f7bfad2cc1423662828addf1
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 514c20708863..99a859cb5742 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -195,6 +195,7 @@ let
           symlinkJoin {
             name = "php-with-extensions-${version}";
             inherit version;
+            inherit (php) dev;
             nativeBuildInputs = [ makeWrapper ];
             passthru = {
               inherit buildEnv packages extensions;
