From: "snyh" <snyh@snyh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoPackage: fix preFixup failing
Date: Sun, 16 Apr 2017 01:32:14 +0000
Message-ID: <24942.patch.12f52d234e40@nixpkgs.nixlore.dev>
In-Reply-To: <24942@nixpkgs.nixlore.dev>
References: <24942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24942/commits/12f52d234e40f7302c0aa41c737cfa5c18053cca
X-GitHub-Login: snyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preFixup is always failed if the target package hasn't any
binary output.
---
 pkgs/development/go-modules/generic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index adac53f78282..b17395f6d87e 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -184,7 +184,7 @@ go.stdenv.mkDerivation (
   '';
 
   preFixup = preFixup + ''
-    find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' +
+    find $bin/bin -type f -exec ${removeExpr removeReferences} '{}' + || true
   '';
 
   shellHook = ''
