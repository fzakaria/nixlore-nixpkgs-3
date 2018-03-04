From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] Cleanup
Date: Sun, 04 Mar 2018 14:14:26 +0000
Message-ID: <36293.patch.0d0021588015@nixpkgs.nixlore.dev>
In-Reply-To: <36293@nixpkgs.nixlore.dev>
References: <36293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36293/commits/0d0021588015105696eb4981da7a835ec6b2e45b
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/closure-info.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
index 2154432b7e0a..58d70b4b0631 100644
--- a/pkgs/build-support/closure-info.nix
+++ b/pkgs/build-support/closure-info.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
 
   builder = builtins.toFile "builder"
     ''
-      if [ -e .attrs.sh ]; then . .attrs.sh; fi
+      . .attrs.sh
 
       out=''${outputs[out]}
 
