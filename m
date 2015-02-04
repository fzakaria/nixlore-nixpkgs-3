From: "Joseph Abrahamson" <me@jspha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Platforms for file derivation to include darwin
Date: Wed, 04 Feb 2015 20:42:07 +0000
Message-ID: <6154.patch.d6dd4fd9d06e@nixpkgs.nixlore.dev>
In-Reply-To: <6154@nixpkgs.nixlore.dev>
References: <6154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6154/commits/d6dd4fd9d06ef3124bccdaafe0599fb6ff80ad26
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/file/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index 015820916c74..f0a27c8bcbf4 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -13,6 +13,6 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://darwinsys.com/file";
     description = "A program that shows the type of files";
-    platforms = with stdenv.lib.platforms; allBut darwin;
+    platforms = stdenv.lib.platforms.all;
   };
 }
