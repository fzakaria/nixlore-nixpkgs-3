From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] casync: restrict to linux
Date: Sun, 24 Jun 2018 23:21:35 +0000
Message-ID: <42541.patch.0dfc32989118@nixpkgs.nixlore.dev>
In-Reply-To: <42541@nixpkgs.nixlore.dev>
References: <42541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42541/commits/0dfc32989118c5441df52676de90a865e6e0abf9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libacl is required, which is linux-only.
---
 pkgs/applications/networking/sync/casync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/casync/default.nix b/pkgs/applications/networking/sync/casync/default.nix
index 38c9e07367f8..82dd3a506dee 100644
--- a/pkgs/applications/networking/sync/casync/default.nix
+++ b/pkgs/applications/networking/sync/casync/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     description = "Content-Addressable Data Synchronizer";
     homepage    = https://github.com/systemd/casync;
     license     = licenses.lgpl21;
-    platforms   = platforms.all;
+    platforms   = platforms.linux;
     maintainers = with maintainers; [ flokli ];
   };
 }
