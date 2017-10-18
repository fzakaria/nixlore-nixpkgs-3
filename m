From: "CarlOlson" <CarlOlson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow: dont include cudatoolkit unless cudaSupport is used
Date: Wed, 18 Oct 2017 17:36:06 +0000
Message-ID: <30548.patch.59e4476b904c@nixpkgs.nixlore.dev>
In-Reply-To: <30548@nixpkgs.nixlore.dev>
References: <30548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30548/commits/59e4476b904cd0383a74e7b447dab4023d80f956
X-GitHub-Login: CarlOlson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 00a5df843c5e..5691dd9ea189 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -38,10 +38,12 @@ buildPythonPackage rec {
 
   # cudatoolkit is split (see https://github.com/NixOS/nixpkgs/commit/bb1c9b027d343f2ce263496582d6b56af8af92e6)
   # However this means that libcusolver is not loadable by tensor flow. So we undo the split here.
-  cudatoolkit_joined = symlinkJoin {
-    name = "unsplit_cudatoolkit";
-    paths = [ cudatoolkit.out
-              cudatoolkit.lib ];};
+  cudatoolkit_joined = if cudaSupport then
+    symlinkJoin {
+      name = "unsplit_cudatoolkit";
+      paths = [ cudatoolkit.out
+                cudatoolkit.lib ];
+    } else null;
 
   src = let
       tfurl = sys: proc: pykind:
