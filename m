From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gnutar: set low priority
Date: Thu, 09 May 2019 07:38:49 +0000
Message-ID: <61180.patch.d04a43eec319@nixpkgs.nixlore.dev>
In-Reply-To: <61180@nixpkgs.nixlore.dev>
References: <61180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61180/commits/d04a43eec3197c5b04ab6073977c39579a243ee8
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83254ec1af301c1a1178942b106c2e89ecfde8a2)
---
 pkgs/tools/archivers/gnutar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
index a6f5052ad08a..8ec34ce6730b 100644
--- a/pkgs/tools/archivers/gnutar/default.nix
+++ b/pkgs/tools/archivers/gnutar/default.nix
@@ -62,5 +62,7 @@ stdenv.mkDerivation rec {
 
     maintainers = [ ];
     platforms = stdenv.lib.platforms.all;
+
+    priority = 10;
   };
 }
