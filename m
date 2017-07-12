From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Re-added `overrideAttrs` in `makeOverridable`
Date: Wed, 12 Jul 2017 02:34:53 +0000
Message-ID: <27319.patch.5a5f8613e09b@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319/commits/5a5f8613e09b9a94466e564b0d8fa18da022c34d
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 66260c8a4863..35538641aa82 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -65,6 +65,11 @@ rec {
         overrideDerivation = newArgs: overridePackage (self: super: {
           val = lib.overrideDerivation super.val newArgs;
         });
+
+        ${if val ? overrideAttrs then "overrideAttrs" else null} = fdrv:
+          overridePackage (self: super: {
+            val = super.val.overrideAttrs fdrv;
+          });
       })) // (lib.optionalAttrs (builtins.isFunction val) {
         __functor = _: val;
         extend = throw "extend not yet supported for functors";
