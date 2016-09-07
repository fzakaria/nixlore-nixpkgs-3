From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] overrideNativeDrv: Provide an override function so that the expression for coreutilsMinimal in make-bootstrap-tools-cross.nix works again.
Date: Wed, 07 Sep 2016 06:24:29 +0000
Message-ID: <18386.patch.b4eec1b6ae9a@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/b4eec1b6ae9a32d83fb66b5d7c2fdae476229ad4
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index a89ee37e8495..0b49ed0c07db 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -195,6 +195,10 @@ rec {
      to a set where the nativeDrv has been replaced with a new
      derivation but the crossDrv is the same as before.
 
+     It also provides an appropriate "override" function in the new
+     set that behaves like the override function usually does,
+     overriding both the native and cross derivation.
+
      Note: if the old derivation does not have a crossDrv, the
      set returned by this function will have a crossDrv attribute that
      should not be evaluated because it will result in an error.
@@ -204,7 +208,9 @@ rec {
     let
       nativeDrv = newNativeDrv;
       crossDrv = old.crossDrv;
-    in nativeDrv // { inherit crossDrv nativeDrv; };
+      override = newArgs: overrideNativeDrv
+        (newNativeDrv.override newArgs) (old.override newArgs);
+    in nativeDrv // { inherit crossDrv nativeDrv override; };
 
   /* Given a set of new packages and a set of old packages, produces a
      set with the same attribute names as the set of new packages,
