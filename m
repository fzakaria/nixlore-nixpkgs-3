From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.options: automatically generate example for types.bool
Date: Wed, 21 Sep 2016 16:07:26 +0000
Message-ID: <18816.patch.9c0c65dc4c72@nixpkgs.nixlore.dev>
In-Reply-To: <18816@nixpkgs.nixlore.dev>
References: <18816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18816/commits/9c0c65dc4c7212e7c8a64dfbfa16f97b73592278
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the boilerplate that is written for boolean options.
---
 lib/options.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 444ec37e6eaf..c5aac7601e62 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -93,16 +93,22 @@ rec {
           visible = opt.visible or true;
           readOnly = opt.readOnly or false;
           type = opt.type.name or null;
-        }
-        // (if opt ? example then { example = scrubOptionValue opt.example; } else {})
-        // (if opt ? default then { default = scrubOptionValue opt.default; } else {})
-        // (if opt ? defaultText then { default = opt.defaultText; } else {});
+        };
+        docOptionDefault =
+          if opt ? defaultText then { default = opt.defaultText; }
+          else if opt ? default then { default = scrubOptionValue opt.default; }
+          else { };
+        docOptionExample =
+          if opt ? example then { example = scrubOptionValue opt.example; }
+          else if opt.type == lib.types.bool then
+            { example = !docOptionDefault.default or false; }
+          else { };
 
         subOptions =
           let ss = opt.type.getSubOptions opt.loc;
           in if ss != {} then optionAttrSetToDocList' opt.loc ss else [];
       in
-        [ docOption ] ++ subOptions) (collect isOption options);
+        [ (docOption // docOptionDefault // docOptionExample) ] ++ subOptions) (collect isOption options);
 
 
   /* This function recursively removes all derivation attributes from
