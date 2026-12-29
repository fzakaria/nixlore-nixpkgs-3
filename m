From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rancher: 2.16.0 -> 2.16.1
Date: Tue, 29 Dec 2026 10:57:23 +0000
Message-ID: <608876.patch.3c7255e06c26@nixpkgs.nixlore.dev>
In-Reply-To: <608876@nixpkgs.nixlore.dev>
References: <608876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608876/commits/3c7255e06c2670b0dc0153d2c9555a365d80f0b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rancher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rancher/package.nix b/pkgs/by-name/ra/rancher/package.nix
index d3d24d05bdbf..563d1fe7d364 100644
--- a/pkgs/by-name/ra/rancher/package.nix
+++ b/pkgs/by-name/ra/rancher/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "rancher";
-  version = "2.16.0";
+  version = "2.16.1";
 
   src = fetchFromGitHub {
     owner = "rancher";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FBr/Se4267tLs06deZ0MWeKf4yvzOebn+lXOCn64Evw=";
+    hash = "sha256-EuxGFjq3ujIXciW5eD039QVxInmRLWkxH8DA6Rz2YRc=";
   };
 
   env.CGO_ENABLED = 0;
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     "-static"
   ];
 
-  vendorHash = "sha256-DTidYR+viP/kifSPaAhE8F9ad4YCfAYI9FOaCQYNXd0=";
+  vendorHash = "sha256-hbi5iILQM4q4ja3qLy3RQM0vQHfoMo6fwrF1pcCXV1Y=";
 
   postInstall = ''
     mv $out/bin/cli $out/bin/rancher
