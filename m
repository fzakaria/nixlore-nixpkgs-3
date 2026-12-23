From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/47] spiffe-vault: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:54 +0000
Message-ID: <606552.patch.4c2c0f680b2e@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/4c2c0f680b2ee544e6f60a3f4f8c0251cb0083f6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spiffe-vault/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spiffe-vault/package.nix b/pkgs/by-name/sp/spiffe-vault/package.nix
index 23f29f3d16b8..6034b342ed79 100644
--- a/pkgs/by-name/sp/spiffe-vault/package.nix
+++ b/pkgs/by-name/sp/spiffe-vault/package.nix
@@ -37,8 +37,8 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X github.com/philips-labs/spiffe-vault/cmd/spiffe-vault/cli.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X \"github.com/philips-labs/spiffe-vault/cmd/spiffe-vault/cli.buildDate=$(cat SOURCE_DATE_EPOCH)\""
+    ldflags+=("-X github.com/philips-labs/spiffe-vault/cmd/spiffe-vault/cli.gitCommit=$(cat COMMIT)")
+    ldflags+=("-X \"github.com/philips-labs/spiffe-vault/cmd/spiffe-vault/cli.buildDate=$(cat SOURCE_DATE_EPOCH)\"")
   '';
 
   preCheck = ''
@@ -51,6 +51,8 @@ buildGoModule (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
   versionCheckProgramArg = "version";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Integrates Spiffe and Vault to have secretless authentication";
     homepage = "https://github.com/philips-labs/spiffe-vault";
