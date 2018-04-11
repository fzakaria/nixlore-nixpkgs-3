From: "Stefan Matting" <smatting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Swap incorrect TheanoWithoutCuda with TheanoWithCuda
Date: Wed, 11 Apr 2018 13:45:02 +0000
Message-ID: <38769.patch.21571980b0fe@nixpkgs.nixlore.dev>
In-Reply-To: <38769@nixpkgs.nixlore.dev>
References: <38769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38769/commits/21571980b0fec4c950cb2c0f9d2635ca64622c8d
X-GitHub-Login: smatting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7657ffc359d..f3f9b420d0a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13113,13 +13113,13 @@ in {
   };
 
   TheanoWithoutCuda = self.Theano.override {
-    cudaSupport = true;
-    cudnnSupport = true;
+    cudaSupport = false;
+    cudnnSupport = false;
   };
 
   TheanoWithCuda = self.Theano.override {
-    cudaSupport = false;
-    cudnnSupport = false;
+    cudaSupport = true;
+    cudnnSupport = true;
   };
 
   thespian = callPackage ../development/python-modules/thespian { };
