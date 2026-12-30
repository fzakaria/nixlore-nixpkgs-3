From: "Nikhil Singh" <nikhil@semi.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmuxPlugins.minimal-tmux-status: track the default branch in updateScript
Date: Wed, 30 Dec 2026 13:07:02 +0000
Message-ID: <609420.patch.ede8d3591c7e@nixpkgs.nixlore.dev>
In-Reply-To: <609420@nixpkgs.nixlore.dev>
References: <609420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609420/commits/ede8d3591c7eb5c9a4380ce310065017cd80e2cb
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkTmuxPlugin gains an updateScriptArgs passthrough for nix-update-script.
minimal-tmux-status has no releases or tags, so plain nix-update (stable
mode) finds nothing to update; --version=branch makes the updateScript
bump to the latest commit and set unstable-YYYY-MM-DD, which is what the
automated updaters run.

Assisted-by: OpenCode (glm-latest)
---
 pkgs/misc/tmux-plugins/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 35e220b10db5..86a02178d872 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -33,6 +33,7 @@ let
       preInstall ? "",
       postInstall ? "",
       path ? lib.getName pluginName,
+      updateScriptArgs ? [ ],
       ...
     }:
     if lib.hasAttr "dependencies" a then
@@ -47,7 +48,7 @@ let
             strictDeps = true;
             __structuredAttrs = true;
 
-            passthru.updateScript = nix-update-script { };
+            passthru.updateScript = nix-update-script { extraArgs = updateScriptArgs; };
 
             inherit
               pluginName
@@ -523,6 +524,8 @@ in
     pluginName = "minimal-tmux-status";
     rtpFilePath = "minimal.tmux";
     version = "0-unstable-2026-10-30";
+    # upstream has no releases/tags, so updates must track the default branch
+    updateScriptArgs = [ "--version=branch" ];
     src = fetchFromGitHub {
       owner = "semi710";
       repo = "minimal-tmux-status";
