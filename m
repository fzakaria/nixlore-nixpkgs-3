From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.meta-types: inline conditionals instead of lib.optionals inside concatMap
Date: Thu, 24 Dec 2026 20:38:50 +0000
Message-ID: <607035.patch.a708b78bd65f@nixpkgs.nixlore.dev>
In-Reply-To: <607035@nixpkgs.nixlore.dev>
References: <607035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607035/commits/a708b78bd65f4c3b0817d9ef3f01339028bf7a16
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta-types.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/meta-types.nix b/lib/meta-types.nix
index a907d1676061..4dc7f48f0747 100644
--- a/lib/meta-types.nix
+++ b/lib/meta-types.nix
@@ -102,7 +102,8 @@ lib.fix (self: {
           self.errors self.attrs ctx attrs
         else
           concatMap (
-            name: lib.optionals (!verify attrs.${name}) (self.errors t "${ctx}.${name}" attrs.${name})
+            name:
+            if !verify attrs.${name} then self.errors t "${ctx}.${name}" attrs.${name} else [ ]
           ) (attrNames attrs);
     };
 
@@ -224,7 +225,7 @@ lib.fix (self: {
           concatMap (
             k:
             if fieldVerifiers ? ${k} then
-              lib.optionals (!fieldVerifiers.${k} v.${k}) (self.errors fields.${k} "${ctx}.${k}" v.${k})
+              if !fieldVerifiers.${k} v.${k} then self.errors fields.${k} "${ctx}.${k}" v.${k} else [ ]
             else
               [
                 "${ctx}: key '${k}' is unrecognized; expected one of: \n  [${
