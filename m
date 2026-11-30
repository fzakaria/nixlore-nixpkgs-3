From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cvc5: add versionCheckHook
Date: Mon, 30 Nov 2026 18:24:44 +0000
Message-ID: <595697.patch.b8e1bf242e97@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/b8e1bf242e97fb5733227846b42df6247658148c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/cv/cvc5/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
index f73e3b8e3a79..fc50e3d4f436 100644
--- a/pkgs/by-name/cv/cvc5/package.nix
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -14,6 +14,7 @@
   boost,
   jdk,
   libpoly,
+  versionCheckHook,
   nix-update-script,
   _experimental-update-script-combinators,
 
@@ -76,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     (nix-update-script {
       extraArgs = [ "--version-regex=^cvc5-([0-9.]+)$" ];
