From: "Rail Aliiev" <rail@mozilla.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skopeo: fix man installation path
Date: Tue, 04 Jun 2019 04:09:08 +0000
Message-ID: <62646.patch.6c4bceef05c9@nixpkgs.nixlore.dev>
In-Reply-To: <62646@nixpkgs.nixlore.dev>
References: <62646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62646/commits/6c4bceef05c9d2daead63babdca458f684595656
X-GitHub-Login: rail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the man installation path and so it's properly linked to
`/run/current-system/sw/share/man/man1/skopeo.1.gz`.
---
 pkgs/development/tools/skopeo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
index 66941ca281ef..6dfda2bbfe6c 100644
--- a/pkgs/development/tools/skopeo/default.nix
+++ b/pkgs/development/tools/skopeo/default.nix
@@ -44,7 +44,7 @@ buildGoPackage rec {
   postBuild = ''
     # depends on buildGoPackage not changing …
     pushd ./go/src/${goPackagePath}
-    make install-docs MANINSTALLDIR="$man"
+    make install-docs MANINSTALLDIR="$man/share/man"
     popd
   '';
 
