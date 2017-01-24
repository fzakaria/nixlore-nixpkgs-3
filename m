From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] Add lifecycle stages to nixpkgs
Date: Tue, 24 Jan 2017 14:25:10 +0000
Message-ID: <22096.patch.d0e1bd6933ef@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096/commits/d0e1bd6933efbb4bb9115a281b1d0c46be79e4cd
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .release-stage.nix |  7 +++++++
 default.nix        |  2 +-
 lib/lifecycle.nix  | 34 ++++++++++++++++++++++++++++++++++
 3 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 .release-stage.nix
 create mode 100644 lib/lifecycle.nix

diff --git a/.release-stage.nix b/.release-stage.nix
new file mode 100644
index 000000000000..e7538a66bade
--- /dev/null
+++ b/.release-stage.nix
@@ -0,0 +1,7 @@
+let
+  fileContents = (import lib/strings.nix).fileContents;
+in
+{
+  stage = "unstable";
+  version = fileContents ./.version;
+}
diff --git a/default.nix b/default.nix
index 8171f4149d2f..66ce3c207d30 100644
--- a/default.nix
+++ b/default.nix
@@ -6,4 +6,4 @@ if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.
 
 else
 
-  import ./pkgs/top-level/impure.nix
+  (import ./lib/lifecycle.nix).checked (import ./pkgs/top-level/impure.nix)
diff --git a/lib/lifecycle.nix b/lib/lifecycle.nix
new file mode 100644
index 000000000000..dc6ecfefd8bc
--- /dev/null
+++ b/lib/lifecycle.nix
@@ -0,0 +1,34 @@
+let
+  stages = context: rec {
+    unstable    = { ok = true; };
+    stable      = { ok = true; };
+    deprecated  = { ok = true; warnMessage = ''
+      Version ${context.version} of nixpkgs is depricated!
+
+      This release channel will not be updated after ${context.noUpdatesAfter}.
+      Please migrate to release ${context.nextStableVersion}.
+    ''; };
+    unsupported = { ok = false; abortMessage = ''
+      Release ${context.version} is not supported anymore.
+      The maintainer will not add security patches anymore.
+
+      If you need to use ${context.version} to reproduce an older setup,
+      please pin your nix channel to a specific release.
+
+      For example, if you're building a project with `nix-build`:
+      NIX_PATH=nixos=https://github.com/nixos/nixpkgs/archive/$GIT_SHA.tar.gz nix-build -A myprog
+
+      See the manual for more information.
+    ''; };
+  };
+  stage_context = (import ../.release-stage.nix);
+  stage = (stages stage_context).${stage_context.stage};
+in
+{
+  checked = passthrough:
+    if stage.ok
+    then  if stage ? warnMessage
+          then builtins.trace stage.warnMessage passthrough
+          else passthrough
+    else abort stage.abortMessage;
+}
