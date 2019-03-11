From: "Ben Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] db: enable parallel building
Date: Mon, 11 Mar 2019 20:30:05 +0000
Message-ID: <57446.patch.bdc2bb37e289@nixpkgs.nixlore.dev>
In-Reply-To: <57446@nixpkgs.nixlore.dev>
References: <57446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57446/commits/bdc2bb37e2896925529421b9f943808ec5c17b2f
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to work without issue and speeds up builds
---
 pkgs/development/libraries/db/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
index c3ca9aa442bd..bb501fb9c68d 100644
--- a/pkgs/development/libraries/db/generic.nix
+++ b/pkgs/development/libraries/db/generic.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (rec {
     rm -rf $out/docs
   '';
 
+  enableParallelBuilding = true;
+
   doCheck = true;
 
   checkPhase = ''
