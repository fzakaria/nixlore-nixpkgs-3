From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] set passthru in extendDerivation
Date: Mon, 03 Sep 2018 11:28:18 +0000
Message-ID: <45972.patch.674936c89f43@nixpkgs.nixlore.dev>
In-Reply-To: <45972@nixpkgs.nixlore.dev>
References: <45972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45972/commits/674936c89f432c413dde00cbdbd1baa22bf13734
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index d942f54ee798..677ea99f8d24 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -136,8 +136,10 @@ rec {
     let
       outputs = drv.outputs or [ "out" ];
 
+      passthruMerged = if drv ? passthru then (drv.passthru // passthru) else passthru;
+
       commonAttrs = drv // (builtins.listToAttrs outputsList) //
-        ({ all = map (x: x.value) outputsList; }) // passthru;
+        ({ all = map (x: x.value) outputsList; }) // passthru // { passthru = passthruMerged; };
 
       outputToAttrListElement = outputName:
         { name = outputName;
