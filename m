From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlterm: Disable darwin compilaton
Date: Mon, 13 Jun 2016 01:38:12 +0000
Message-ID: <16204.patch.b3edfdbe217d@nixpkgs.nixlore.dev>
In-Reply-To: <16204@nixpkgs.nixlore.dev>
References: <16204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16204/commits/b3edfdbe217d401873f9e90d9099fc34ab34fec4
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mlterm does not compile on darwin due to utmp.h not found.
---
 pkgs/applications/misc/mlterm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mlterm/default.nix b/pkgs/applications/misc/mlterm/default.nix
index cfcff9554e7d..80d0c136628e 100644
--- a/pkgs/applications/misc/mlterm/default.nix
+++ b/pkgs/applications/misc/mlterm/default.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = https://sourceforge.net/projects/mlterm/;
     license = licenses.bsd2;
     maintainers = [ maintainers.vrthra ];
-    platforms = with platforms; linux ++ darwin;
+    platforms = with platforms; linux;
   };
 }
