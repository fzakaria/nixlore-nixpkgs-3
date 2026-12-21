From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fleet: skip expiring dev license test
Date: Mon, 21 Dec 2026 00:56:50 +0000
Message-ID: <605289.patch.095d06cbe4ec@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289/commits/095d06cbe4ec2fc7263ed28a32a5baeffe85a026
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/fl/fleet/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 2a9089afc5a7..ca32bbd811f2 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -93,6 +93,11 @@ buildGoModule (finalAttrs: {
 
   tags = [ "full" ];
 
+  checkFlags = [
+    # Hardcoded dev license JWT in cmd/fleet/serve.go expires periodically
+    "-skip=^TestInitLicense/dev_license$"
+  ];
+
   doInstallCheck = true;
   versionCheckProgramArg = "version";
   nativeInstallCheckInputs = [
