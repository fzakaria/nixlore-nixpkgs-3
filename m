From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/generators.nix: broaden toINI usage
Date: Fri, 07 Sep 2018 08:39:13 +0000
Message-ID: <46303.patch.4f6c3a1cf380@nixpkgs.nixlore.dev>
In-Reply-To: <46303@nixpkgs.nixlore.dev>
References: <46303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46303/commits/4f6c3a1cf380cb8967290c45ed22821bc5f34ae7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index f5faf7007860..9ac43f6cf06f 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -101,7 +101,7 @@ rec {
    */
   toINI = {
     # apply transformations (e.g. escapes) to section names
-    mkSectionName ? (name: libStr.escape [ "[" "]" ] name),
+    mkSectionName ? (name: "[" + (libStr.escape [ "[" "]" ] name) + "]"),
     # format a setting line from key and value
     mkKeyValue    ? mkKeyValueDefault {} "="
   }: attrsOfAttrs:
@@ -111,7 +111,7 @@ rec {
           libStr.concatStringsSep sep
             (libAttr.mapAttrsToList mapFn attrs);
         mkSection = sectName: sectValues: ''
-          [${mkSectionName sectName}]
+          ${mkSectionName sectName}
         '' + toKeyValue { inherit mkKeyValue; } sectValues;
     in
       # map input to ini sections
