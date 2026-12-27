From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eilmeldung: add tzdb to check inputs
Date: Sun, 27 Dec 2026 19:27:52 +0000
Message-ID: <608181.patch.4fb8178270d2@nixpkgs.nixlore.dev>
In-Reply-To: <608181@nixpkgs.nixlore.dev>
References: <608181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608181/commits/4fb8178270d2e84aaae1fbf005bcaed529b4db3f
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227192752.bpObPOvijAUJeq3H8Db2jE6o5r9RSlm7fzZKQCUTPX0@z>

---
 pkgs/by-name/ei/eilmeldung/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
index 5f4c5a978c77..5e831ece66a8 100644
--- a/pkgs/by-name/ei/eilmeldung/package.nix
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  tzdata,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,7 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    tzdata
+  ];
 
   meta = {
     description = "Feature-rich TUI RSS reader based on the news-flash library";
