From: "Constantine Glen Evans" <cevans@evanslabs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libunique: add darwin
Date: Wed, 01 Apr 2020 03:16:19 +0000
Message-ID: <83914.patch.45c9ad32fdea@nixpkgs.nixlore.dev>
In-Reply-To: <83914@nixpkgs.nixlore.dev>
References: <83914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83914/commits/45c9ad32fdea5cb46a62742ef317e1b3dfb43880
X-GitHub-Login: cgevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libunique builds, and dependencies appear to build and run correctly,
in OS X.
---
 pkgs/development/libraries/libunique/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libunique/default.nix b/pkgs/development/libraries/libunique/default.nix
index d6566978a6bb..502fd27ebb6c 100644
--- a/pkgs/development/libraries/libunique/default.nix
+++ b/pkgs/development/libraries/libunique/default.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     homepage = "https://wiki.gnome.org/Attic/LibUnique";
     description = "A library for writing single instance applications";
     license = stdenv.lib.licenses.lgpl21;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
