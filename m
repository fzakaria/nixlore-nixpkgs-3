From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teams/obs: init
Date: Mon, 14 Dec 2026 16:37:49 +0000
Message-ID: <602389.patch.07717a234f06@nixpkgs.nixlore.dev>
In-Reply-To: <602389@nixpkgs.nixlore.dev>
References: <602389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602389/commits/07717a234f06321be92052e26adf2df11d9ec91f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b7d27f4dad4f2a61a327d7405617137add24b62)
---
 maintainers/team-list.nix                      | 4 ++++
 pkgs/applications/video/obs-studio/default.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 82cb43f7cacd..e6873a62ad89 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -604,6 +604,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  obs = {
+    github = "obs";
+  };
+
   ocaml = {
     github = "ocaml";
     enableFeatureFreezePing = true;
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 69b4bb465a1f..cf182954ff52 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -263,5 +263,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
     ];
     mainProgram = "obs";
+    teams = [ lib.teams.obs ];
   };
 })
