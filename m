From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onnxruntime: add rocmSupport to passthru
Date: Tue, 22 Dec 2026 03:20:42 +0000
Message-ID: <605832.patch.5a43f5ca5a61@nixpkgs.nixlore.dev>
In-Reply-To: <605832@nixpkgs.nixlore.dev>
References: <605832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605832/commits/5a43f5ca5a619fc25acd3d836ca3cd0602c483aa
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index e5bf08f22be1..2226236539df 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -491,7 +491,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    inherit cudaSupport cudaPackages ncclSupport; # for the python module
+    inherit
+      cudaSupport
+      cudaPackages
+      ncclSupport
+      rocmSupport
+      ; # for the python module
     inherit protobuf;
     tests = lib.optionalAttrs pythonSupport {
       python = python3Packages.onnxruntime;
