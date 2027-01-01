From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent-metrics: add mainProgram, modernize
Date: Fri, 01 Jan 2027 14:45:50 +0000
Message-ID: <610177.patch.a9f8b2dc8a34@nixpkgs.nixlore.dev>
In-Reply-To: <610177@nixpkgs.nixlore.dev>
References: <610177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610177/commits/a9f8b2dc8a34c2ada97db6336050326cb6be100c
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-agent-metrics/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
index cf7f07a2e3d4..068334afc3f3 100644
--- a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
@@ -3,9 +3,11 @@
   buildGoModule,
   fetchFromGitHub,
 }:
+
 buildGoModule (finalAttrs: {
   pname = "buildkite-agent-metrics";
   version = "5.13.0";
+  __structuredAttrs = true;
 
   __darwinAllowLocalNetworking = true;
 
@@ -17,7 +19,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "buildkite-agent-metrics";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mO+exMGQMHZUpwT5IqlDcLdYL+e0Fo+2/arhHFjixZI=";
   };
 
@@ -26,15 +28,22 @@ buildGoModule (finalAttrs: {
   # This is a Google Cloud Function and is not needed for compiling the binary
   excludedPackages = [ "./cloud_function" ];
 
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
   postInstall = ''
     mkdir -p $lambda/bin
     mv $out/bin/lambda $lambda/bin
   '';
 
   meta = {
-    description = "Command-line tool (and Lambda) for collecting Buildkite agent metrics";
+    description = "A command-line tool (and Lambda) for collecting Buildkite agent metrics";
     homepage = "https://github.com/buildkite/buildkite-agent-metrics";
+    changelog = "https://github.com/buildkite/buildkite-agent-metrics/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ cbrxyz ];
+    mainProgram = "buildkite-agent-metrics";
   };
 })
