From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kafkactl: add passthru.updateScript
Date: Tue, 15 Dec 2026 13:01:45 +0000
Message-ID: <602765.patch.1ada6a828247@nixpkgs.nixlore.dev>
In-Reply-To: <602765@nixpkgs.nixlore.dev>
References: <602765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602765/commits/1ada6a82824730d78cee238b488a533ea44fc2f0
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafkactl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kafkactl/package.nix b/pkgs/by-name/ka/kafkactl/package.nix
index a835775d215d..2d8e882b1cd9 100644
--- a/pkgs/by-name/ka/kafkactl/package.nix
+++ b/pkgs/by-name/ka/kafkactl/package.nix
@@ -3,6 +3,7 @@
   buildGo127Module,
   fetchFromGitHub,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -37,6 +38,8 @@ buildGo127Module (finalAttrs: {
 
   versionCheckProgramArg = "version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/deviceinsight/kafkactl";
     changelog = "https://github.com/deviceinsight/kafkactl/blob/v${finalAttrs.version}/CHANGELOG.md";
