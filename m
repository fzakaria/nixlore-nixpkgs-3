From: "Hamish Hutchings" <moredhel@aoeu.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: refactor out icon dependency
Date: Tue, 17 Jul 2018 09:59:09 +0000
Message-ID: <43656.patch.3b3a96b9f5e6@nixpkgs.nixlore.dev>
In-Reply-To: <43656@nixpkgs.nixlore.dev>
References: <43656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43656/commits/3b3a96b9f5e6284cda5b9ccb91952ec13fee2731
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The url of the icon has changed and is unstable.
This strips out the dependency on the icon.
---
 pkgs/development/web/postman/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index c51e1595ee72..5bdb2a0fa5db 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -16,15 +16,9 @@ stdenv.mkDerivation rec {
 
   buildPhase = ":";   # nothing to build
 
-  icon = fetchurl {
-    url = "https://www.getpostman.com/img-rebrand/logo.png";
-    sha256 = "0jdhl9c07b1723j2f172z3s5p5lh8sqa1rcvdzz3h6z5zwn21g7v";
-  };
-
   desktopItem = makeDesktopItem {
     name = "postman";
     exec = "postman";
-    icon = "${icon}";
     comment = "API Development Environment";
     desktopName = "Postman";
     genericName = "Postman";
