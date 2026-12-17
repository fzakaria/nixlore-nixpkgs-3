From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trurl: modernize
Date: Thu, 17 Dec 2026 22:26:21 +0000
Message-ID: <603976.patch.d7afd8917962@nixpkgs.nixlore.dev>
In-Reply-To: <603976@nixpkgs.nixlore.dev>
References: <603976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603976/commits/d7afd891796250021322e43db2fbf58e0eff2fc2
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trurl/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trurl/package.nix b/pkgs/by-name/tr/trurl/package.nix
index 5b91524f03f5..902cb2fcae17 100644
--- a/pkgs/by-name/tr/trurl/package.nix
+++ b/pkgs/by-name/tr/trurl/package.nix
@@ -9,14 +9,16 @@
   versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "trurl";
   version = "0.16.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "curl";
     repo = "trurl";
-    rev = "trurl-${version}";
+    tag = "trurl-${finalAttrs.version}";
     hash = "sha256-JzxSxHM72GaHTlTWCv1iEGNWA9F3hSd/L26vNYm1A9c=";
   };
 
@@ -60,7 +62,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Command line tool for URL parsing and manipulation";
     homepage = "https://curl.se/trurl";
-    changelog = "https://github.com/curl/trurl/releases/tag/trurl-${version}";
+    changelog = "https://github.com/curl/trurl/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.curl;
     maintainers = with lib.maintainers; [
       christoph-heiss
@@ -69,4 +71,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     mainProgram = "trurl";
   };
-}
+})
