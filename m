From: "Luca Bruno" <luca.bruno@immobiliare.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add overrideDerivation to makeOverridable. Closes #4017
Date: Thu, 11 Sep 2014 09:51:24 +0000
Message-ID: <4033.patch.d0669d0805da@nixpkgs.nixlore.dev>
In-Reply-To: <4033@nixpkgs.nixlore.dev>
References: <4033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4033/commits/d0669d0805da19f56691e654e43de2a963d5ccec
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index bfa61169efb1..32fb0ff0a926 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -62,6 +62,8 @@ rec {
             makeOverridable f (origArgs // (if builtins.isFunction newArgs then newArgs origArgs else newArgs));
           deepOverride = newArgs:
             makeOverridable f (lib.overrideExisting (lib.mapAttrs (deepOverrider newArgs) origArgs) newArgs);
+          overrideDerivation = fdrv:
+            makeOverridable (args: overrideDerivation (f args) fdrv) origArgs;
         })
       else ff;
 
