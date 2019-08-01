From: "Atkins" <atkins@fstk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kustomize: fix variable interpolation for version info
Date: Thu, 01 Aug 2019 19:36:20 +0000
Message-ID: <65746.patch.82d9988eb85f@nixpkgs.nixlore.dev>
In-Reply-To: <65746@nixpkgs.nixlore.dev>
References: <65746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65746/commits/82d9988eb85f9f6d0de0da85b564d414d751d00c
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kustomize/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
index 3f1bf29773ba..07d2357a50b6 100644
--- a/pkgs/development/tools/kustomize/default.nix
+++ b/pkgs/development/tools/kustomize/default.nix
@@ -1,7 +1,7 @@
 { lib, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
-  name = "kustomize-${version}";
+  pname = "kustomize";
   version = "3.1.0";
   # rev is the 3.1.0 commit, mainly for kustomize version command output
   rev = "95f3303493fdea243ae83b767978092396169baf";
@@ -9,7 +9,7 @@ buildGoModule rec {
   goPackagePath = "sigs.k8s.io/kustomize";
   subPackages = [ "cmd/kustomize" ];
 
-  buildFlagsArray = let t = "${goPackagePath}/pkg/commands/misc"; in ''
+  buildFlagsArray = let t = "${goPackagePath}/v3/pkg/commands/misc"; in ''
     -ldflags=
       -s -X ${t}.kustomizeVersion=${version}
          -X ${t}.gitCommit=${rev}
@@ -19,7 +19,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     sha256 = "0kigcirkjvnj3xi1p28p9yp3s0lff24q5qcvf8ahjwvpbwka14sh";
     rev = "v${version}";
-    repo = "kustomize";
+    repo = pname;
     owner = "kubernetes-sigs";
   };
 
