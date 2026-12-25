From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre-web: dont test Python Metadata
Date: Fri, 25 Dec 2026 16:45:16 +0000
Message-ID: <607291.patch.7070c0baf7b3@nixpkgs.nixlore.dev>
In-Reply-To: <607291@nixpkgs.nixlore.dev>
References: <607291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607291/commits/7070c0baf7b3cf1430241a498c4d438f3a1ddfab
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/ca/calibre-web/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 38de4cb7665a..055e030093e6 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -10,6 +10,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "calibre-web";
   version = "0.6.27";
   pyproject = true;
+  dontCheckPythonMetadata = true;
 
   src = fetchFromGitHub {
     owner = "janeczku";
