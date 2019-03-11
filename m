From: "Ben Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] db: enable parallel building
Date: Mon, 11 Mar 2019 20:12:49 +0000
Message-ID: <57441.patch.686e5d2f3213@nixpkgs.nixlore.dev>
In-Reply-To: <57441@nixpkgs.nixlore.dev>
References: <57441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57441/commits/686e5d2f3213b009c793b86f59b624621905a64b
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
