From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor with hoogle enabled fails with null dependencies
Date: Wed, 16 Jun 2021 02:28:36 +0000
Message-ID: <82245.c861988100@nixpkgs.nixlore.dev>
In-Reply-To: <82245@nixpkgs.nixlore.dev>
References: <82245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82245#issuecomment-861988100
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although this doesn't tackle the root cause of a `null` package sneaking in (via `executableHaskellDepends`), it does effectively treat the symptom by just ignoring any `null` packages.

```diff
diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
index cfa06b045de..fb2f893943c 100644
--- a/pkgs/development/haskell-modules/hoogle.nix
+++ b/pkgs/development/haskell-modules/hoogle.nix
@@ -63,10 +63,11 @@ buildPackages.stdenv.mkDerivation {
   passAsFile = ["buildCommand"];

   buildCommand = ''
-    ${lib.optionalString (packages != [] -> docPackages == [])
+    ${let packages' = lib.filter (p: p != null) packages;
+      in lib.optionalString (packages' != [] -> docPackages == [])
        ("echo WARNING: localHoogle package list empty, even though"
        + " the following were specified: "
-       + lib.concatMapStringsSep ", " (p: p.name) packages)}
+       + lib.concatMapStringsSep ", " (p: p.name) packages')}
     mkdir -p $out/share/doc/hoogle

     echo importing builtin packages
```
