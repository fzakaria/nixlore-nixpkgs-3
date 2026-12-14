From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail: pass python packages to buildPythonPath
Date: Mon, 14 Dec 2026 10:36:30 +0000
Message-ID: <602269.patch.a9749bf5b1d1@nixpkgs.nixlore.dev>
In-Reply-To: <602269@nixpkgs.nixlore.dev>
References: <602269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602269/commits/a9749bf5b1d13b2bfe30b5477ee79d3eefae5df1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fae2645a7789cec8bcec0ca8d6ed01555a68638e)
---
 pkgs/by-name/cl/claws-mail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index f078c748baf5..5f51a0e88df8 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -339,7 +339,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   preFixup = ''
-    buildPythonPath "$out $pythonPkgs"
+    buildPythonPath "$out ${toString pythonPkgs}"
     gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share" --prefix PYTHONPATH : "$program_PYTHONPATH")
   '';
 
