From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Fix eval
Date: Thu, 05 Jul 2018 15:56:36 +0000
Message-ID: <43074.patch.5abbd829f7a2@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/5abbd829f7a2c341554a320597d3b52c5a57f0e9
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jsduck/default.nix | 2 +-
 pkgs/top-level/php-packages.nix           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/jsduck/default.nix b/pkgs/development/tools/jsduck/default.nix
index 8e880adfa3c2..d46cbd46d76c 100644
--- a/pkgs/development/tools/jsduck/default.nix
+++ b/pkgs/development/tools/jsduck/default.nix
@@ -15,7 +15,7 @@ in wrapCommand pname {
     description = "Simple JavaScript Duckumentation generator.";
     homepage    = https://github.com/senchalabs/jsduck;
     license     = with licenses; gpl3;
-    maintainers = with stdenv.lib.maintainers; [ periklis ];
+    maintainers = with maintainers; [ periklis ];
     platforms   = platforms.unix;
   };
 }
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 7f28da4ffd0b..79bd94c708e7 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -437,7 +437,7 @@ let
       url = "https://github.com/squizlabs/PHP_CodeSniffer/releases/download/${version}/phpcbf.phar";
       sha256 = "1ah065gzmr11njp1if5bc4b19f4izilqwr06m84yb7af18qr77ls";
     };
-  in wrapCommand "phpcbf" {
+  in pkgs.wrapCommand "phpcbf" {
     inherit version;
     executable = "${php}/bin/php";
     makeWrapperArgs = ["--add-flags ${phar}"];
