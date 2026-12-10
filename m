From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] mautrix-twitter: use mkMautrixBridge
Date: Thu, 10 Dec 2026 02:55:59 +0000
Message-ID: <600133.patch.95f80d498746@nixpkgs.nixlore.dev>
In-Reply-To: <600133@nixpkgs.nixlore.dev>
References: <600133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600133/commits/95f80d498746f12b442083630a7d09630afeccf2
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-twitter/package.nix | 40 ++++++---------------
 1 file changed, 10 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-twitter/package.nix b/pkgs/by-name/ma/mautrix-twitter/package.nix
index 65b1fea76793..e1840e2e9a37 100644
--- a/pkgs/by-name/ma/mautrix-twitter/package.nix
+++ b/pkgs/by-name/ma/mautrix-twitter/package.nix
@@ -1,46 +1,26 @@
 {
   lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nix-update-script,
-  versionCheckHook,
+  mkMautrixBridge,
+  # Use goolm, the pure-Go implementation of the Olm protocol, for end-to-end
+  # encryption. goolm is the default upstream since December 2026; set this to
+  # false to use libolm instead.
+  withGoolm ? true,
 }:
 
-buildGoModule (finalAttrs: {
+mkMautrixBridge {
   pname = "mautrix-twitter";
-  tag = "v0.2612.0";
   version = "26.12";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "twitter";
-    tag = finalAttrs.tag;
-    hash = "sha256-imHQstzCJxu+QdQoNTz4vzDmzZSGgVj5qijrua5N2OU=";
-  };
-
+  tag = "v0.2612.0";
+  hash = "sha256-imHQstzCJxu+QdQoNTz4vzDmzZSGgVj5qijrua5N2OU=";
   vendorHash = "sha256-dkPsNG0EzEf8eI/jLRvY9AutA0M22KLLgN4MtiOENvE=";
 
-  ldflags = [
-    "-X"
-    "main.Tag=${finalAttrs.tag}"
-  ];
-
-  doCheck = true;
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  passthru.updateScript = nix-update-script { };
+  inherit withGoolm;
 
   meta = {
-    homepage = "https://github.com/mautrix/twitter";
     description = "Matrix-Twitter DM puppeting bridge";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       logn
     ];
-    mainProgram = "mautrix-twitter";
   };
-})
+}
