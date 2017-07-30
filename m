From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geogebra: make language configurable via `config.nix`
Date: Sun, 30 Jul 2017 12:51:53 +0000
Message-ID: <27766.patch.3d6e23163d92@nixpkgs.nixlore.dev>
In-Reply-To: <27766@nixpkgs.nixlore.dev>
References: <27766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27766/commits/3d6e23163d92db651ddb7919772b823eb71ae2bd
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f48e16ccdae..4e894b81ac54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18312,7 +18312,9 @@ with pkgs;
 
   gap = callPackage ../applications/science/math/gap { };
 
-  geogebra = callPackage ../applications/science/math/geogebra { };
+  geogebra = callPackage ../applications/science/math/geogebra {
+    language = config.geogebra.language or "en";
+  };
 
   maxima = callPackage ../applications/science/math/maxima {
     sbcl = sbcl_1_3_12;
