From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/47] openhue-cli: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:44 +0000
Message-ID: <606552.patch.0d8e2acafeef@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/0d8e2acafeefa3b6101d45cb18f9969ddca20b76
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openhue-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
index 79925538b606..fddcbc8e8b95 100644
--- a/pkgs/by-name/op/openhue-cli/package.nix
+++ b/pkgs/by-name/op/openhue-cli/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X main.commit=$(cat COMMIT)"
+    ldflags+=("-X main.commit=$(cat COMMIT)")
   '';
 
   postInstall = ''
@@ -50,6 +50,8 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "version";
   versionCheckKeepEnvironment = [ "HOME" ];
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/openhue/openhue-cli/releases/tag/${finalAttrs.version}";
     description = "CLI for interacting with Philips Hue smart lighting systems";
