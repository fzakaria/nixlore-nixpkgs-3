From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stern: build shell completion scripts even when cross-compiling
Date: Mon, 26 Nov 2018 19:59:56 +0000
Message-ID: <51075.patch.5788261d3d1d@nixpkgs.nixlore.dev>
In-Reply-To: <51075@nixpkgs.nixlore.dev>
References: <51075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51075/commits/5788261d3d1de8157d4c1f93b46b86b6efd839fd
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moments after merging #49668 I realized that this is not hard to do
correctly, so here it is now.
---
 .../networking/cluster/stern/default.nix      | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/stern/default.nix b/pkgs/applications/networking/cluster/stern/default.nix
index 75a88d14e4c8..bb0f3229ea5e 100644
--- a/pkgs/applications/networking/cluster/stern/default.nix
+++ b/pkgs/applications/networking/cluster/stern/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
+{ stdenv, lib, buildPackages, buildGoPackage, fetchFromGitHub }:
+
+let isCrossBuild = stdenv.hostPlatform != stdenv.buildPlatform; in
 
 buildGoPackage rec {
   name = "stern-${version}";
@@ -15,14 +17,14 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
-  # Only build shell completion if we're _not_ cross compiling,
-  # because it requires executing the compiled stern binary.
-  postInstall = lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
-    mkdir -p $bin/share/bash-completion/completions
-    $bin/bin/stern --completion bash > $bin/share/bash-completion/completions/stern
-    mkdir -p $bin/share/zsh/site-functions
-    $bin/bin/stern --completion zsh > $bin/share/zsh/site-functions/_stern
-  '';
+  postInstall =
+    let stern = if isCrossBuild then buildPackages.stern else "$bin"; in
+    ''
+      mkdir -p $bin/share/bash-completion/completions
+      ${stern}/bin/stern --completion bash > $bin/share/bash-completion/completions/stern
+      mkdir -p $bin/share/zsh/site-functions
+      ${stern}/bin/stern --completion zsh > $bin/share/zsh/site-functions/_stern
+    '';
 
   meta = with lib; {
     description      = "Multi pod and container log tailing for Kubernetes";
