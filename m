From: =?utf-8?q?Steve_M=C3=BCller?= <st.mueller@dzh-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix unrecognized "--with-curlwrappers" configure flag on PHP >= 5.5
Date: Tue, 15 Dec 2015 14:26:02 +0000
Message-ID: <11742.patch.bee77b120472@nixpkgs.nixlore.dev>
In-Reply-To: <11742@nixpkgs.nixlore.dev>
References: <11742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11742/commits/bee77b1204725bf847007bae465ee38b3bfc304e
X-GitHub-Login: deeky666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 2c5546482907..80ef80e81e73 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -9,7 +9,9 @@ let
   generic =
     { version, sha256 }:
 
-    let php7 = lib.versionAtLeast version "7.0"; in
+    let
+      php54 = lib.versionOlder version "5.5";
+      php7 = lib.versionAtLeast version "7.0"; in
 
     composableDerivation.composableDerivation {} (fixed: {
 
@@ -223,7 +225,7 @@ let
         bcmathSupport = config.php.bcmath or true;
         socketsSupport = config.php.sockets or true;
         curlSupport = config.php.curl or true;
-        curlWrappersSupport = (!php7) && (config.php.curlWrappers or true);
+        curlWrappersSupport = (php54) && (config.php.curlWrappers or true);
         gettextSupport = config.php.gettext or true;
         pcntlSupport = config.php.pcntl or true;
         postgresqlSupport = config.php.postgresql or true;
