From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 13 Mar 2016 15:40:06 +0000
Message-ID: <13890.patch.5685e81b5429@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890/commits/5685e81b54297a1e15d1ccd61168112bcd494c32
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 585495469b24..3471ec874d2a 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -60,11 +60,13 @@ rec {
         { override = newArgs: makeOverridable f (overrideWith newArgs);
           overrideDerivation = fdrv:
             makeOverridable (args: overrideDerivation (f args) fdrv) origArgs;
+          originalArgs = origArgs;
         })
       else if builtins.isFunction ff then
         { override = newArgs: makeOverridable f (overrideWith newArgs);
           __functor = self: ff;
           overrideDerivation = throw "overrideDerivation not yet supported for functors";
+          originalArgs = origArgs;
         }
       else ff;
 
@@ -108,6 +110,7 @@ rec {
       pkgs = f finalArgs;
       mkAttrOverridable = name: pkg: pkg // {
         override = newArgs: mkAttrOverridable name (f (finalArgs // newArgs)).${name};
+        originalArgs = finalArgs;
       };
     in lib.mapAttrs mkAttrOverridable pkgs;
 
