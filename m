From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] libgpuarray: fix build
Date: Fri, 12 Apr 2019 12:42:58 +0000
Message-ID: <59352.patch.d3634b0facaa@nixpkgs.nixlore.dev>
In-Reply-To: <59352@nixpkgs.nixlore.dev>
References: <59352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59352/commits/d3634b0facaa420f9818d098955d7cc6aefd9712
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move cmake into nativeBuildInputs

(cherry picked from commit ad1e7b09c085cb3a7972d4a59bdca685d25c3ccb)
---
 pkgs/development/python-modules/libgpuarray/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libgpuarray/default.nix b/pkgs/development/python-modules/libgpuarray/default.nix
index ef01fde2daa7..6babc6ae0145 100644
--- a/pkgs/development/python-modules/libgpuarray/default.nix
+++ b/pkgs/development/python-modules/libgpuarray/default.nix
@@ -66,8 +66,9 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
+  nativeBuildInputs = [ cmake ];
+
   buildInputs = [
-    cmake
     cython
     nose
   ];
