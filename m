From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kustomize: enable structuredAttrs
Date: Mon, 21 Dec 2026 00:43:06 +0000
Message-ID: <605283.patch.e680a91ed4be@nixpkgs.nixlore.dev>
In-Reply-To: <605283@nixpkgs.nixlore.dev>
References: <605283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605283/commits/e680a91ed4bef7335440b8fd596d4dbdae35ff94
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kustomize/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ku/kustomize/package.nix b/pkgs/by-name/ku/kustomize/package.nix
index f11c76a868ab..35bb2415bd6c 100644
--- a/pkgs/by-name/ku/kustomize/package.nix
+++ b/pkgs/by-name/ku/kustomize/package.nix
@@ -46,6 +46,8 @@ buildGo127Module (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "version";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Customization of kubernetes YAML configurations";
     mainProgram = "kustomize";
