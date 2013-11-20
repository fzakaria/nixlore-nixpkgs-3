From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] Partial revert of b09f8110dbcb8bc8a1fcdb3e9a5dddb0956aba96
Date: Wed, 20 Nov 2013 15:48:10 +0000
Message-ID: <1250.patch.06fe4d9904e7@nixpkgs.nixlore.dev>
In-Reply-To: <1250@nixpkgs.nixlore.dev>
References: <1250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1250/commits/06fe4d9904e7b79f8b2cd94761237b72431acc62
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't mean to commit this change

Signed-off-by: Shea Levy <shea@shealevy.com>
---
 pkgs/development/interpreters/python/wrapper.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index a408397ef89a..34af23740d5d 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -22,11 +22,6 @@
       rm -f "$out/bin/$prg"
       makeWrapper "${python}/bin/$prg" "$out/bin/$prg" --set PYTHONHOME "$out"
     done
-
-    if [ -f ${python}/nix-support/setup-hook ]; then
-        mkdir -p $out/nix-support/
-        ln -sv ${python}/nix-support/setup-hook $out/nix-support
-    fi
   '' + postBuild;
 }) // {
   inherit python;
