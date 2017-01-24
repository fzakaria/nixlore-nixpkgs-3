From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Revert "Add lifecycle stages to nixpkgs"
Date: Tue, 24 Jan 2017 14:25:11 +0000
Message-ID: <22096.patch.99e0b3d73ca6@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096/commits/99e0b3d73ca64c398a7aa612f3f4da1ccb641cd4
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 766adc0ab7b71920775bcb4cf85e59be8d2accc6.
---
 .release-stage.nix |  7 -------
 default.nix        |  2 +-
 lib/lifecycle.nix  | 34 ----------------------------------
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 .release-stage.nix
 delete mode 100644 lib/lifecycle.nix

diff --git a/.release-stage.nix b/.release-stage.nix
deleted file mode 100644
index e7538a66bade..000000000000
--- a/.release-stage.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-let
-  fileContents = (import lib/strings.nix).fileContents;
-in
-{
-  stage = "unstable";
-  version = fileContents ./.version;
-}
diff --git a/default.nix b/default.nix
index 66ce3c207d30..8171f4149d2f 100644
--- a/default.nix
+++ b/default.nix
@@ -6,4 +6,4 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
 
 else
 
-  (import ./lib/lifecycle.nix).checked (import ./pkgs/top-level/impure.nix)
+  import ./pkgs/top-level/impure.nix
diff --git a/lib/lifecycle.nix b/lib/lifecycle.nix
deleted file mode 100644
index dc6ecfefd8bc..000000000000
--- a/lib/lifecycle.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-let
-  stages = context: rec {
-    unstable    = { ok = true; };
-    stable      = { ok = true; };
-    deprecated  = { ok = true; warnMessage = ''
-      Version ${context.version} of nixpkgs is depricated!
-
-      This release channel will not be updated after ${context.noUpdatesAfter}.
-      Please migrate to release ${context.nextStableVersion}.
-    ''; };
-    unsupported = { ok = false; abortMessage = ''
-      Release ${context.version} is not supported anymore.
-      The maintainer will not add security patches anymore.
-
-      If you need to use ${context.version} to reproduce an older setup,
-      please pin your nix channel to a specific release.
-
-      For example, if you're building a project with `nix-build`:
-      NIX_PATH=nixos=https://github.com/nixos/nixpkgs/archive/$GIT_SHA.tar.gz nix-build -A myprog
-
-      See the manual for more information.
-    ''; };
-  };
-  stage_context = (import ../.release-stage.nix);
-  stage = (stages stage_context).${stage_context.stage};
-in
-{
-  checked = passthrough:
-    if stage.ok
-    then  if stage ? warnMessage
-          then builtins.trace stage.warnMessage passthrough
-          else passthrough
-    else abort stage.abortMessage;
-}
