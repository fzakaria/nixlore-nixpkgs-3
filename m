From: "Junyoung Clare Jang" <jjc9310@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean: 3.4.2 -> 3.5.1
Date: Thu, 20 Feb 2020 17:34:02 +0000
Message-ID: <80652.patch.5f7e3870e5d4@nixpkgs.nixlore.dev>
In-Reply-To: <80652@nixpkgs.nixlore.dev>
References: <80652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80652/commits/5f7e3870e5d40e004ad7c5075a6170753c717200
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.4.2 is not compilable with GCC >= 9.1

(cherry picked from commit b71c03e4836c251ee344fc57a9ad2e4ff16ebd46)
---
 pkgs/applications/science/logic/lean/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/lean/default.nix b/pkgs/applications/science/logic/lean/default.nix
index 9bf54a5f0940..726bac5c50e2 100644
--- a/pkgs/applications/science/logic/lean/default.nix
+++ b/pkgs/applications/science/logic/lean/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lean";
-  version = "3.4.2";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
-    owner  = "leanprover";
+    owner  = "leanprover-community";
     repo   = "lean";
     rev    = "v${version}";
-    sha256 = "0zpnfg6kyg120rrdr336i1lymmzz4xgcqpn96iavhzhlaanmx55l";
+    sha256 = "0m7knf1hfbn2v6p6kmqxlx8c40p5nzv8d975w2xwljaccc42j1yp";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -27,3 +27,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ thoughtpolice gebner ];
   };
 }
+
