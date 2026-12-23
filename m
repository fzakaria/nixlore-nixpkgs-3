From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gose: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:56:31 +0000
Message-ID: <606561.patch.ced0f2e90956@nixpkgs.nixlore.dev>
In-Reply-To: <606561@nixpkgs.nixlore.dev>
References: <606561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606561/commits/ced0f2e90956df25b6c697815bc43f23d5c2d106
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gose/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gose/package.nix b/pkgs/by-name/go/gose/package.nix
index 8c8779b6ea46..f32e931920fa 100644
--- a/pkgs/by-name/go/gose/package.nix
+++ b/pkgs/by-name/go/gose/package.nix
@@ -54,7 +54,9 @@ buildGoModule {
   ];
 
   # Skipping test which relies on internet services.
-  checkFlags = "-skip TestShortener";
+  checkFlags = [
+    "-skip=TestShortener"
+  ];
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -68,6 +70,8 @@ buildGoModule {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Modern and scalable file-uploader focusing on scalability and simplicity";
     homepage = "https://codeberg.org/stv0g/gose";
