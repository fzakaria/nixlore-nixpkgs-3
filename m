From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mealie: 3.31.0 -> 3.33.0
Date: Mon, 14 Dec 2026 12:50:02 +0000
Message-ID: <602312.patch.7f4d1352cdd1@nixpkgs.nixlore.dev>
In-Reply-To: <602312@nixpkgs.nixlore.dev>
References: <602312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602312/commits/7f4d1352cdd1b0288f8131d4a9ace5668401a569
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df377a707fc59f0f7a722ba6bed37ec0d7f89e63)
---
 pkgs/by-name/me/mealie/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 35d16ae474ca..710ad2cb6e4f 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -21,12 +21,12 @@
 let
   pnpm = pnpm_12;
 
-  version = "3.31.0";
+  version = "3.33.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     tag = "v${version}";
-    hash = "sha256-12/yaK3gZprx5/uXCf8BIMCNU7tg6ironjyH0ln6Cj4=";
+    hash = "sha256-lCBhOu0Dhun9O2ttdX+z0OclGFlqdmIkJCE8bUFZcDk=";
   };
 
   frontend = stdenv.mkDerivation (finalAttrs: {
@@ -50,7 +50,7 @@ let
       inherit (finalAttrs) version src;
       sourceRoot = "${finalAttrs.src.name}/frontend";
       fetcherVersion = 5;
-      hash = "sha256-9y9ZJOb+Rx2QPDHlbkVwLRC0b61n7zVvWiEGffLAFYk=";
+      hash = "sha256-GMmqBccGFvHU5R5DR8N4HXputG1oQLsQzULrT/uRoak=";
     };
 
     env = {
@@ -123,6 +123,9 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
       itsdangerous
       jinja2
       lxml
+      meteorjson
+      meteorjson-orjson
+      odfpy
       openai
       orjson
       paho-mqtt
@@ -134,7 +137,9 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
       pydantic-settings
       pyhumps
       pyjwt
+      pypdf
       python-dateutil
+      python-docx
       python-dotenv
       python-ldap
       python-multipart
@@ -144,6 +149,7 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
       recipe-scrapers
       requests
       sqlalchemy
+      striprtf
       text-unidecode
       typing-extensions
       tzdata
