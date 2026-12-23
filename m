From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/47] yamlfmt: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:31:02 +0000
Message-ID: <606552.patch.b5e978efb180@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/b5e978efb180326376a453b64343f0978ae46748
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yamlfmt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yamlfmt/package.nix b/pkgs/by-name/ya/yamlfmt/package.nix
index d849079f0587..3c3ba4d9e682 100644
--- a/pkgs/by-name/ya/yamlfmt/package.nix
+++ b/pkgs/by-name/ya/yamlfmt/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X=main.commit=$(<.git_head)"
+    ldflags+=("-X=main.commit=$(<.git_head)")
   '';
 
   # Test failure in vendored yaml package, see:
@@ -42,6 +42,8 @@ buildGoModule (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Extensible command line tool or library to format yaml files";
     homepage = "https://github.com/google/yamlfmt";
