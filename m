From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] lib/types: only show ... in loaOf warning when necessary
Date: Thu, 30 Jan 2020 07:14:11 +0000
Message-ID: <78814.patch.6fc46fbb177e@nixpkgs.nixlore.dev>
In-Reply-To: <78814@nixpkgs.nixlore.dev>
References: <78814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78814/commits/6fc46fbb177e22d467c9d92d0fac8581afa81246
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index cbbea00058d0..6eebc20829c6 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -354,6 +354,7 @@ rec {
                 };
               option = concatStringsSep "." loc;
               sample = take 3 def.value;
+              more = lib.optionalString (length def.value > 3) "... ";
               list = concatMapStrings (x: ''{ ${nameAttr} = "${x.${nameAttr} or "unnamed"}"; ...} '') sample;
               set = concatMapStrings (x: ''${x.${nameAttr} or "unnamed"} = {...}; '') sample;
               msg = ''
@@ -363,10 +364,10 @@ rec {
                 See https://git.io/fj2zm for more information.
                 Do
                   ${option} =
-                    { ${set}...}
+                    { ${set}${more}}
                 instead of
                   ${option} =
-                    [ ${list}...]
+                    [ ${list}${more}]
               '';
             in
               lib.warn msg res
