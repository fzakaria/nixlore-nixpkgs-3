From: "dhash" <me@dha.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bazelisk: update meta and add nixos test
Date: Fri, 01 Jan 2027 04:57:15 +0000
Message-ID: <610052.patch.dfe75b4a7526@nixpkgs.nixlore.dev>
In-Reply-To: <610052@nixpkgs.nixlore.dev>
References: <610052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610052/commits/dfe75b4a7526faca5a92a4b909efe972278bebeb
X-GitHub-Login: DhashS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Google Gemini)
---
 pkgs/by-name/ba/bazelisk/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bazelisk/package.nix b/pkgs/by-name/ba/bazelisk/package.nix
index 1af195304a58..6d78d3df256b 100644
--- a/pkgs/by-name/ba/bazelisk/package.nix
+++ b/pkgs/by-name/ba/bazelisk/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -23,11 +24,19 @@ buildGoModule (finalAttrs: {
     "-X github.com/bazelbuild/bazelisk/core.BazeliskVersion=v${finalAttrs.version}"
   ];
 
+  passthru.tests = {
+    inherit (nixosTests) bazelisk;
+  };
+
   meta = {
     description = "User-friendly launcher for Bazel";
     mainProgram = "bazelisk";
     longDescription = ''
-      BEWARE: This package does not work on NixOS.
+      A user-friendly launcher for Bazel that automatically downloads and
+      runs the correct Bazel version for a given project.
+
+      On NixOS, enable the `programs.bazelisk` module to set up `nix-ld`,
+      `envfs`, and a system `/etc/bazel.bazelrc` with Nix store tool paths.
     '';
     homepage = "https://github.com/bazelbuild/bazelisk";
     changelog = "https://github.com/bazelbuild/bazelisk/releases/tag/${finalAttrs.src.tag}";
