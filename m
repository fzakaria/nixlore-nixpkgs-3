From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce Elm closure
Date: Fri, 12 Aug 2016 16:10:47 +0000
Message-ID: <15800.c239489001@nixpkgs.nixlore.dev>
In-Reply-To: <15800@nixpkgs.nixlore.dev>
References: <15800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15800#issuecomment-239489001
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti indeed.

I can get it down from 1.7G to 50MB using following patch:

```
diff --git a/pkgs/development/compilers/elm/packages/elm-compiler.nix b/pkgs/development/compilers/elm/packages/elm-compiler.nix
index f6a92b6..d1c0171 100644
--- a/pkgs/development/compilers/elm/packages/elm-compiler.nix
+++ b/pkgs/development/compilers/elm/packages/elm-compiler.nix
@@ -13,8 +13,10 @@ mkDerivation {
     sha256 = "17y0jlii81mnjywknblcv1nfja51slmwrhz9x8w144b0sblcj0if";
     rev = "e44deafaf9cbf3749484070f267f03a368711adb";
   };
-  isLibrary = true;
+  isLibrary = false;
   isExecutable = true;
+  enableSharedLibraries = false;
+  enableSharedExecutables = false;
   libraryHaskellDepends = [
     aeson aeson-pretty_0_7_2 ansi-terminal ansi-wl-pprint base binary
     bytestring containers directory edit-distance filepath indents
```

But `elm-make` and others can't be compiled then since `elm-compiler` library doesn't exist. Does that mean we have to build `elm-compiler` twice?
