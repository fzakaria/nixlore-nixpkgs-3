From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] parmetis: propagate metis
Date: Tue, 22 Dec 2026 14:24:13 +0000
Message-ID: <605994.patch.d09b1f81165b@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/d09b1f81165b88c154534f827a41fedad799bbcc
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

parmetis.h includes metis.h, so consumers need metis on the propagated
build inputs.
---
 pkgs/by-name/pa/parmetis/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index da3fb9ed995e..a1fd9bfcfc0b 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -30,10 +30,14 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
   buildInputs = [
     gklib
-    metis
     mpi
   ];
 
+  # parmetis.h includes metis.h
+  propagatedBuildInputs = [
+    metis
+  ];
+
   configurePhase = ''
     runHook preConfigure
 
