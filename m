From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fleet: pin yarn to nodejs_24 for frontend build
Date: Mon, 21 Dec 2026 00:56:48 +0000
Message-ID: <605289.patch.819ba6bdb82c@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289/commits/819ba6bdb82c19006bc4147888f96e5d910c062a
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/fl/fleet/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 53c29b47c9e2..596146f7d102 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   stdenvNoCC,
+  yarn,
   yarnConfigHook,
   yarnBuildHook,
   nodejs_24,
@@ -29,7 +30,11 @@ let
     strictDeps = true;
 
     nativeBuildInputs = [
-      yarnConfigHook
+      (yarnConfigHook.override {
+        yarn = yarn.override {
+          nodejs = nodejs_24;
+        };
+      })
       yarnBuildHook
       nodejs_24
     ];
