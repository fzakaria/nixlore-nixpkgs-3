From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] protobuf.full: enable strictDeps, structuredAttrs
Date: Mon, 28 Dec 2026 03:20:34 +0000
Message-ID: <608326.patch.1eae515b1695@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/1eae515b1695105d98e64094b5c6f1c47bc140b2
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032034.zTKTPlk4nhSK2g993-1FPChL8Tlj2ab0PFdl_yRxY9Q@z>

---
 pkgs/development/libraries/protobuf/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index a7f0fed672b0..c4f3d6a1255b 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -231,6 +231,8 @@ stdenv.mkDerivation (finalAttrs: {
     full = symlinkJoin {
       inherit (finalAttrs.finalPackage) name;
       paths = finalAttrs.finalPackage.all;
+      strictDeps = true;
+      __structuredAttrs = true;
     };
   };
 
