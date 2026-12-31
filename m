From: "Louis Dalibard" <louis.dalibard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packet: 0.5.3 -> 0.7.3
Date: Thu, 31 Dec 2026 09:39:16 +0000
Message-ID: <609759.patch.e658248f6eba@nixpkgs.nixlore.dev>
In-Reply-To: <609759@nixpkgs.nixlore.dev>
References: <609759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609759/commits/e658248f6ebacf1c4388cd46f59374e53b8d9861
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
index 08c4ce6fce25..f99be879b6d1 100644
--- a/pkgs/by-name/pa/packet/package.nix
+++ b/pkgs/by-name/pa/packet/package.nix
@@ -24,18 +24,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "packet";
-  version = "0.5.3";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "nozwock";
     repo = "packet";
     tag = finalAttrs.version;
-    hash = "sha256-zR2WZER49xsxaiZbFGFOukHE3w0odxVi9WJTI4FSWJ0=";
+    hash = "sha256-1dSdvWScywpNlZZ+ZNK/5KH+uCfFgo/PuAf7T1yvdQA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ODrM8oGQpi+DpG4YQYibtVHbicuHOjZAlZ1wW2Gulec=";
+    hash = "sha256-jseOUOEykYBOYldY1YeuCMyB4cQSlCNthRez3rBOcy0=";
   };
 
   nativeBuildInputs = [
