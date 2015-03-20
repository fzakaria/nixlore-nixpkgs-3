From: "Johannes Bornhold" <johannes@rhodecode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libatomic_ops: Allow on all unix platforms
Date: Fri, 20 Mar 2015 13:39:33 +0000
Message-ID: <6909.patch.c30b11c776b1@nixpkgs.nixlore.dev>
In-Reply-To: <6909@nixpkgs.nixlore.dev>
References: <6909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6909/commits/c30b11c776b17922793e39395534deb14d05c686
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libatomic_ops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libatomic_ops/default.nix b/pkgs/development/libraries/libatomic_ops/default.nix
index 0e8dae7bb911..35ffe6d5fa59 100644
--- a/pkgs/development/libraries/libatomic_ops/default.nix
+++ b/pkgs/development/libraries/libatomic_ops/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation {
     description = ''A library for semi-portable access to hardware-provided atomic memory update operations'';
     license = stdenv.lib.licenses.gpl2Plus ;
     maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
