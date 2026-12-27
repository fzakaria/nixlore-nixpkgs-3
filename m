From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eilmeldung: add tzdb to check inputs
Date: Sun, 27 Dec 2026 19:27:52 +0000
Message-ID: <608181.patch.20db7d954556@nixpkgs.nixlore.dev>
In-Reply-To: <608181@nixpkgs.nixlore.dev>
References: <608181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608181/commits/20db7d9545566e74bb55a482f8044a3bb012c1b8
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eilmeldung/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
index 5f4c5a978c77..9abd7eefa0e5 100644
--- a/pkgs/by-name/ei/eilmeldung/package.nix
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  tzdata,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [ versionCheckHook tzdata ];
 
   meta = {
     description = "Feature-rich TUI RSS reader based on the news-flash library";
