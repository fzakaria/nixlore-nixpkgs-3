From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/78] goDeps: support for mercurial repos
Date: Mon, 06 Jun 2016 01:50:56 +0000
Message-ID: <16017.patch.fc9bc9eba5c4@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017/commits/fc9bc9eba5c4017fbaca19c32f021ee5e976d89c
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 4f4fa3275175..cc355c6e5d75 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -1,4 +1,4 @@
-{ go, govers, parallel, lib, fetchgit }:
+{ go, govers, parallel, lib, fetchgit, fetchhg }:
 
 { name, buildInputs ? [], nativeBuildInputs ? [], passthru ? {}, preFixup ? ""
 
@@ -48,7 +48,11 @@ let
         fetchgit {
           inherit (goDep.fetch) url rev sha256;
         }
-        else {};
+      else if goDep.fetch.type == "hg" then
+        fetchhg {
+          inherit (goDep.fetch) url rev sha256;
+        }
+      else {};
     };
 
   importGodeps = { depsFile, filterPackages ? [] }:
