From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] artem: fix missing man page and shell completions
Date: Wed, 30 Dec 2026 13:22:32 +0000
Message-ID: <609424.patch.7bda46fa3192@nixpkgs.nixlore.dev>
In-Reply-To: <609424@nixpkgs.nixlore.dev>
References: <609424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609424/commits/7bda46fa319208cc8174a9a4332f8076f6e8ca06
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132232.IXZ0swFeRTBL_DyuDu_WsUhy46XtpJ198vnYA4q4rr0@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ar/artem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/artem/package.nix b/pkgs/by-name/ar/artem/package.nix
index 86c53a03c2aa..9e1d28e3c138 100644
--- a/pkgs/by-name/ar/artem/package.nix
+++ b/pkgs/by-name/ar/artem/package.nix
@@ -32,9 +32,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    installManPage $releaseDir/build/artem-*/out/artem.1
-    installShellCompletion $releaseDir/build/artem-*/out/artem.{bash,fish} \
-      --zsh $releaseDir/build/artem-*/out/_artem
+    installManPage $releaseDir/build/artem/*/out/artem.1
+    installShellCompletion $releaseDir/build/artem/*/out/artem.{bash,fish} \
+      --zsh $releaseDir/build/artem/*/out/_artem
   '';
 
   meta = {
