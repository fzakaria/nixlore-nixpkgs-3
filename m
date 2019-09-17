From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bullet: fix darwin build
Date: Tue, 17 Sep 2019 13:19:53 +0000
Message-ID: <68963.patch.46b4933d31dd@nixpkgs.nixlore.dev>
In-Reply-To: <68963@nixpkgs.nixlore.dev>
References: <68963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68963/commits/46b4933d31ddd76c39fab406a4461f16b568b1d5
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/bullet/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/bullet/default.nix b/pkgs/development/libraries/bullet/default.nix
index f6041802a9c5..1e5d31ba7d7c 100644
--- a/pkgs/development/libraries/bullet/default.nix
+++ b/pkgs/development/libraries/bullet/default.nix
@@ -40,7 +40,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=argument-outside-range";
+  NIX_CFLAGS_COMPILE = stdenv.lib.optionals stdenv.cc.isClang [
+    "-Wno-error=argument-outside-range"
+    "-Wno-error=c++11-narrowing"
+  ];
 
   meta = with stdenv.lib; {
     description = "A professional free 3D Game Multiphysics Library";
