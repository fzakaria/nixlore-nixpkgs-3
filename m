From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/obs: init
Date: Sun, 13 Dec 2026 08:19:32 +0000
Message-ID: <601740.patch.8b7d27f4dad4@nixpkgs.nixlore.dev>
In-Reply-To: <601740@nixpkgs.nixlore.dev>
References: <601740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601740/commits/8b7d27f4dad4f2a61a327d7405617137add24b62
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                      | 4 ++++
 pkgs/applications/video/obs-studio/default.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d128023df958..fa3cd5c0a980 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -603,6 +603,10 @@ with lib.maintainers;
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
index 13d845a7b81b..f6ca49ef1900 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -360,5 +360,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-darwin"
     ];
     mainProgram = "obs";
+    teams = [ lib.teams.obs ];
   };
 })
