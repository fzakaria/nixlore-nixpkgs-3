From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irrlicht: link to X11 libs explicitly
Date: Tue, 30 May 2017 22:59:18 +0000
Message-ID: <26265.patch.c14bf4f2b19d@nixpkgs.nixlore.dev>
In-Reply-To: <26265@nixpkgs.nixlore.dev>
References: <26265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26265/commits/c14bf4f2b19d64e2cc4ed70fa2bc4f08b4328745
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows applications that require irrlicht to depend on the X
libraries implicitly rather than explicitly.
---
 pkgs/development/libraries/irrlicht/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/irrlicht/default.nix b/pkgs/development/libraries/irrlicht/default.nix
index 71bb871a45d7..bc3e1a20abba 100644
--- a/pkgs/development/libraries/irrlicht/default.nix
+++ b/pkgs/development/libraries/irrlicht/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildPhase = ''
-    make sharedlib NDEBUG=1
+    make sharedlib NDEBUG=1 "LDFLAGS=-lX11 -lGL -lXxf86vm"
   '';
 
   preInstall = ''
