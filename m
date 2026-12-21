From: "Michael Fairley" <4374785+mfairley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fleet: pass --offline to yarn in frontend preBuild
Date: Mon, 21 Dec 2026 00:56:49 +0000
Message-ID: <605289.patch.f2b9ce942f38@nixpkgs.nixlore.dev>
In-Reply-To: <605289@nixpkgs.nixlore.dev>
References: <605289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605289/commits/f2b9ce942f388b34bd55027f9d275a23884e119b
X-GitHub-Login: mfairley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/fl/fleet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 596146f7d102..2a9089afc5a7 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -48,7 +48,7 @@ let
     yarnBuildScript = "webpack";
 
     preBuild = ''
-      yarn generate:osquery-sql-parser
+      yarn --offline generate:osquery-sql-parser
     '';
 
     installPhase = ''
