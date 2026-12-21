From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: add updateScript
Date: Mon, 21 Dec 2026 01:33:54 +0000
Message-ID: <605303.patch.065c70191c56@nixpkgs.nixlore.dev>
In-Reply-To: <605303@nixpkgs.nixlore.dev>
References: <605303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605303/commits/065c70191c56fd9d408bf5450b326be661d689e8
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/gh/gh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 9de8efa3d4bd..4b824ae9e453 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -10,6 +10,7 @@
   writableTmpDirAsHomeHook,
   git,
   openssh,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -89,6 +90,8 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GitHub CLI tool";
     homepage = "https://cli.github.com/";
