From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kustomize: simplify derivation
Date: Mon, 02 Sep 2019 16:02:22 +0000
Message-ID: <67954.patch.e144d2550a90@nixpkgs.nixlore.dev>
In-Reply-To: <67954@nixpkgs.nixlore.dev>
References: <67954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67954/commits/e144d2550a908e447b699aea6b231a5702511b93
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git revision can be obtained, no need to hardcode its value
---
 pkgs/development/tools/kustomize/default.nix | 30 +++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 07d2357a50b6..85de287a5ef3 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -1,28 +1,30 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchgit, git }:
 
 buildGoModule rec {
   pname = "kustomize";
   version = "3.1.0";
-  # rev is the 3.1.0 commit, mainly for kustomize version command output
-  rev = "95f3303493fdea243ae83b767978092396169baf";
 
   goPackagePath = "sigs.k8s.io/kustomize";
   subPackages = [ "cmd/kustomize" ];
 
-  buildFlagsArray = let t = "${goPackagePath}/v3/pkg/commands/misc"; in ''
-    -ldflags=
-      -s -X ${t}.kustomizeVersion=${version}
-         -X ${t}.gitCommit=${rev}
-         -X ${t}.buildDate=unknown
-  '';
-
-  src = fetchFromGitHub {
-    sha256 = "0kigcirkjvnj3xi1p28p9yp3s0lff24q5qcvf8ahjwvpbwka14sh";
+  src = fetchgit {
+    url = "https://github.com/kubernetes-sigs/${pname}";
     rev = "v${version}";
-    repo = pname;
-    owner = "kubernetes-sigs";
+    sha256 = "0z9qg9c1s9g7hjb6gd0ci1mr3rmk3462b7w7dgnyf5fvmhav80d1";
+    leaveDotGit = true;
   };
 
+  preBuild = let t = "${goPackagePath}/v3/pkg/commands/misc"; in ''
+    export GIT_REVISION=$(git -C $src rev-parse HEAD)
+    export buildFlagsArray+=(
+      "-ldflags=
+        -s -X ${t}.kustomizeVersion=${version}
+           -X ${t}.gitCommit=$GIT_REVISION
+           -X ${t}.buildDate=1970-01-01T00:00:00Z")
+  '';
+
+  buildInputs = [ git ];
+
   modSha256 = "0w8sp73pmj2wqrg7x7z8diglyfq6c6gn9mmck0k1gk90nv7s8rf1";
 
   meta = with lib; {
