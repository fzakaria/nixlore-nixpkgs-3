From: "Jean-Philippe Bernardy" <jeanphilippe.bernardy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudnn: add 7.3.1 (over cuda 9.0)
Date: Mon, 29 Oct 2018 09:36:18 +0000
Message-ID: <49381.patch.74fa8bdb911f@nixpkgs.nixlore.dev>
In-Reply-To: <49381@nixpkgs.nixlore.dev>
References: <49381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49381/commits/74fa8bdb911f0a3c7627a05487c153729f8047e9
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this version is required by tensorflow binaries
---
 .../libraries/science/math/cudnn/default.nix           | 10 ++++++++++
 pkgs/top-level/all-packages.nix                        |  3 ++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/default.nix b/pkgs/development/libraries/science/math/cudnn/default.nix
index c89e9e4296cf..8e811685e34e 100644
--- a/pkgs/development/libraries/science/math/cudnn/default.nix
+++ b/pkgs/development/libraries/science/math/cudnn/default.nix
@@ -50,4 +50,14 @@ in
     srcName = "cudnn-${cudatoolkit.majorVersion}-linux-x64-v7.tgz";
     sha256 = "1rfmdd2v47p83fm3sfyvik31gci0q17qs6kjng6mvcsd6akmvb8y";
   };
+
+  cudnn_7_3_cudatoolkit_9_0 = generic rec {
+    version = "7.3.1.20";
+    cudatoolkit = cudatoolkit_9_0;
+    srcName = "cudnn-${cudatoolkit.majorVersion}-linux-x64-v${version}.tgz";
+    sha256 = "15miqnyp8i204y8ay7qf0fyhz51i4rxa1fa3y3lfd9v36v6q0ygw"; # Download won't work
+    # This version must be downloaded from nvidia manually. Use then nix-prefetch-url file:<absolute-path>
+  };
+
+
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57f65c28deb2..0b2f1cab235a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2065,7 +2065,8 @@ with pkgs;
     cudnn6_cudatoolkit_8
     cudnn_cudatoolkit_8
     cudnn_cudatoolkit_9
-    cudnn_cudatoolkit_9_0;
+    cudnn_cudatoolkit_9_0
+    cudnn_7_3_cudatoolkit_9_0;
 
   cudnn = cudnn_cudatoolkit_9;
 
