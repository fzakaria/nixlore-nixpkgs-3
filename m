From: "Simon Jagoe" <simon@simonjagoe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Specify platform compatibility for grin
Date: Sun, 08 Mar 2015 16:40:02 +0000
Message-ID: <6717.patch.aca88a275e71@nixpkgs.nixlore.dev>
In-Reply-To: <6717@nixpkgs.nixlore.dev>
References: <6717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6717/commits/aca88a275e71fb356828f5eb88615590201acb74
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/grin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/grin/default.nix b/pkgs/tools/text/grin/default.nix
index 63c40e86571e..638a044177f3 100644
--- a/pkgs/tools/text/grin/default.nix
+++ b/pkgs/tools/text/grin/default.nix
@@ -15,5 +15,6 @@ pythonPackages.buildPythonPackage rec {
   meta = {
     homepage = https://pypi.python.org/pypi/grin;
     description = "A grep program configured the way I like it.";
+    platform = stdenv.lib.platforms.all;
   };
 }
