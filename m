From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] versatiles: 5.17.1 -> 5.19.0
Date: Tue, 22 Dec 2026 07:10:18 +0000
Message-ID: <605883.patch.1beee2c4dce3@nixpkgs.nixlore.dev>
In-Reply-To: <605883@nixpkgs.nixlore.dev>
References: <605883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605883/commits/1beee2c4dce38480c92a0fe5435e413ef704500e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/versatiles/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index e630db1ff604..db56744d3090 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -14,20 +14,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "versatiles";
-  version = "5.17.1";
+  version = "5.19.0";
 
   src = fetchFromGitHub {
     owner = "versatiles-org";
     repo = "versatiles-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Zn4h8xukpeNJa4sYcwL2oRdu/FCFSvD5oGXRrVzpOQ=";
+    hash = "sha256-qaoUye7RriQGVDcLJeQQ+SrCXz0iUayhKnJv1jSG820=";
   };
 
   cargoHash =
     if stdenv.hostPlatform.isDarwin then
       "sha256-NyK2UcROa2GaFLVfZuNkwtjOuiXpjNvmA/7sUidTVAA="
     else
-      "sha256-1f7abMC0nl2NlCYRRrH9Lr+Nn5m4oi+HKwV7jTMmqQ4=";
+      "sha256-X9qoiPIAWy55Cgpbm5oX666gd2anqhcMiO110cz+Ed4=";
 
   nativeBuildInputs = [
     pkg-config
