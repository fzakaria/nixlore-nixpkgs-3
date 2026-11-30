From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cvc5: add versionCheckHook
Date: Mon, 30 Nov 2026 18:24:45 +0000
Message-ID: <595697.patch.43f9b3ed86c8@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/43f9b3ed86c8aa1cc0e261ce949c602b542d9786
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/cv/cvc5/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
index 79eb1d624c3d..aff4e83cfdd8 100644
--- a/pkgs/by-name/cv/cvc5/package.nix
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -14,6 +14,7 @@
   boost,
   jdk,
   libpoly,
+  versionCheckHook,
   nix-update-script,
   _experimental-update-script-combinators,
 
@@ -69,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script {
       extraArgs = [ "--version-regex=^cvc5-([0-9.]+)$" ];
