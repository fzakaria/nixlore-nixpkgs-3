From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] pkgs/stdenv/linux/default.nix: Express the native derivation overrides using a set instead of a list of strings. This is more flexible and looks nicer.
Date: Wed, 07 Sep 2016 06:24:25 +0000
Message-ID: <18386.patch.873da5aa4014@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/873da5aa4014fb836a19f3afc2a848443ff2ede8
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix         | 13 +++++++------
 pkgs/stdenv/linux/default.nix | 13 ++++++-------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cfbccd528005..a89ee37e8495 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -206,14 +206,15 @@ rec {
       crossDrv = old.crossDrv;
     in nativeDrv // { inherit crossDrv nativeDrv; };
 
-  /* Given a list of attribute names (strings), a set of new packages,
-     and a set of old packages, produces a set that maps the specified
-     attributes to derivations that have the native derivation from the
-     new set but the cross derivation (crossDrv) from the old set. */
-  overrideNativeDrvs = attrs: newPkgs: oldPkgs:
+  /* Given a set of new packages and a set of old packages, produces a
+     set with the same attribute names as the set of new packages,
+     where each attribute value is a derivation that has the native
+     derivation from the new set but the cross derivation (crossDrv)
+     from the old set. */
+  overrideNativeDrvs = newPkgs: oldPkgs:
     let f = (attr: {
       name = attr;
       value = overrideNativeDrv newPkgs.${attr} oldPkgs.${attr};
     });
-    in builtins.listToAttrs (map f attrs);
+    in builtins.listToAttrs (map f (builtins.attrNames newPkgs));
 }
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 674e026880f6..442d6ddfa998 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -292,13 +292,12 @@ rec {
       ];
       */
 
-    overrides = lib.overrideNativeDrvs [
-      "attr" "acl" "bash" "binutils" "bzip2" "coreutils" "diffutils"
-      "findutils" "gawk" "gcc" "glibc" "gnugrep" "gnumake" "gnused"
-      "gnutar" "gnupatch" "gzip" "patchelf" "paxctl" "pcre" "xz"
-      "zlib"
-    ] stage4.pkgs;
-
+    overrides = lib.overrideNativeDrvs {
+      inherit (stage4.pkgs)
+        gzip bzip2 xz bash binutils coreutils diffutils findutils gawk
+        gcc glibc gnumake gnused gnutar gnugrep gnupatch patchelf
+        attr acl paxctl zlib pcre;
+    };
   };
 
 }
