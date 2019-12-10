From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: don't add empty variables (see also #75443)
Date: Tue, 10 Dec 2019 18:46:53 +0000
Message-ID: <75450.c564176132@nixpkgs.nixlore.dev>
In-Reply-To: <75450@nixpkgs.nixlore.dev>
References: <75450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75450#issuecomment-564176132
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that it fixes your project build, even with the broken `makeWrapperArgs`:
```patch
diff --git a/default.nix b/default.nix
index e0b2c15..a168ea8 100644
--- a/default.nix
+++ b/default.nix
@@ -1,11 +1,17 @@
 let nixpkgs = import <nixpkgs> {};
 in
-{ python3 ? nixpkgs.python3,
-  gtk3 ? nixpkgs.gtk3,
+{ python3 ? nixpkgs.python3, librsvg ? nixpkgs.librsvg, makeSetupHook ? nixpkgs.makeSetupHook, makeWrapper ? nixpkgs.makeWrapper
+  ,gtk3 ? nixpkgs.gtk3,
   gobject-introspection ? nixpkgs.gobject-introspection,
   wrapGAppsHook ? nixpkgs.wrapGAppsHook,
   lib ? nixpkgs.lib 
 }:
+
+let
+  wrapGAppsHook = makeSetupHook {
+    deps = [ gtk3 librsvg makeWrapper ];
+  } /home/jtojnar/Projects/nixpkgs/pkgs/build-support/setup-hooks/wrap-gapps-hook2.sh;
+in
 python3.pkgs.buildPythonPackage rec {
   pname = "pye-menu";
   version = "1.0";

```
