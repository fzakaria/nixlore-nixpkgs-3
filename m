From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.makeOverridable: Propagate function arguments
Date: Sat, 29 Sep 2018 19:35:58 +0000
Message-ID: <47535.patch.765f8153147f@nixpkgs.nixlore.dev>
In-Reply-To: <47535@nixpkgs.nixlore.dev>
References: <47535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47535/commits/765f8153147f14df5ed51d26a290d816a996d77d
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously when using `.override` of overridable derivations, it was
impossible to know which arguments it accepts, because the function
argument aren't propagated:

  > lib.functionArgs pkgs.hello.override
  { }
  > pkgs.hello.override { foo = 0; }
  error: anonymous function at /nixpkgs/pkgs/applications/misc/hello/default.nix:1:1 called with unexpected argument 'foo', at /nixpkgs/lib/customisation.nix:69:12
  > pkgs.hello.override { stdenv = pkgs.gccStdenv; }
  { name = "hello-2.10"; ... }

With this change, lib.functionArgs works according to intuition:

  > lib.functionArgs pkgs.hello.override
  { fetchurl = false; stdenv = false; }

Note that builtins.functionArgs does not work with this:

  > builtins.functionArgs pkgs.hello.override
  error: 'functionArgs' requires a function, at (string):1:21

This is due to how lib.setFunctionArgs is implemented: It actually
creates an attribute set with an attribute __functor for the function
and __functionArgs for the arguments. Nix can pretend such attributes to
be functions when they have __functor, but builtins.functionArgs doesn't
automatically use __functionArgs. That's why lib.functionArgs needs to
be used, which checks for the __functionArgs attribute.
---
 lib/customisation.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0107ed33d9e4..dde1a92910e6 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -68,16 +68,17 @@ rec {
     let
       ff = f origArgs;
       overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
+      override = lib.setFunctionArgs (newArgs: makeOverridable f (overrideWith newArgs)) (lib.functionArgs f);
     in
       if builtins.isAttrs ff then (ff // {
-        override = newArgs: makeOverridable f (overrideWith newArgs);
+        inherit override;
         overrideDerivation = fdrv:
           makeOverridable (args: overrideDerivation (f args) fdrv) origArgs;
         ${if ff ? overrideAttrs then "overrideAttrs" else null} = fdrv:
           makeOverridable (args: (f args).overrideAttrs fdrv) origArgs;
       })
       else if lib.isFunction ff then {
-        override = newArgs: makeOverridable f (overrideWith newArgs);
+        inherit override;
         __functor = self: ff;
         overrideDerivation = throw "overrideDerivation not yet supported for functors";
       }
