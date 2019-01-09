From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/33] unvendor lib/pq in concourse/dex
Date: Wed, 09 Jan 2019 07:45:41 +0000
Message-ID: <53691.patch.15c738d16c71@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/15c738d16c71103592b17f4539c6e09fb2aa5bb5
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/concourse/default.nix   | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
index a652c7841574..0c4acff058a7 100644
--- a/pkgs/development/tools/continuous-integration/concourse/default.nix
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -28,13 +28,20 @@ let
   resourceDir = mkResourcesDir resources;
 
   buildConcourse = { name, packages, platforms, passthru ? {}, preBuild ? "" }:
+    let
+      preBuild_ = preBuild;
+    in
     buildGoPackage rec {
       inherit name;
       goPackagePath = "github.com/concourse/concourse";
       subPackages = packages;
       goDeps = ./deps.nix;
       nativeBuildInputs = [ go-packr ];
-      inherit src passthru preBuild;
+      inherit src passthru;
+      preBuild = ''
+        rm -rf $NIX_BUILD_TOP/go/src/github.com/concourse/dex/vendor/github.com/lib/pq
+        ${preBuild_}
+      '';
 
       buildFlagsArray = ''
         -ldflags=
