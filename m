From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] protobuf.full: enable strictDeps, structuredAttrs
Date: Thu, 31 Dec 2026 04:00:21 +0000
Message-ID: <609704.patch.1eae515b1695@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/1eae515b1695105d98e64094b5c6f1c47bc140b2
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
