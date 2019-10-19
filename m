From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: unstable-2019-07-28 -> 0.5.0
Date: Sat, 19 Oct 2019 07:03:05 +0000
Message-ID: <70971.c544109002@nixpkgs.nixlore.dev>
In-Reply-To: <70971@nixpkgs.nixlore.dev>
References: <70971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70971#issuecomment-544109002
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have `diabdat.mpq` but I was able to run the app on darwin and get the screen telling me it's missing (I am curious how it's supposed to work with a Nix install though; where does the file go?)

Here's the diff applied to get to this point:

```diff
diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
index 63149aff678..650d12c112b 100644
--- a/pkgs/games/devilutionx/default.nix
+++ b/pkgs/games/devilutionx/default.nix
@@ -17,10 +17,13 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-
+  '' + (if stdenv.isDarwin then ''
+    mkdir -p $out/Applications
+    mv devilutionx.app $out/Applications
+  '' else ''
     mkdir -p $out/bin
     cp devilutionx $out/bin
-
+  '') + ''
     runHook postInstall
   '';
 
@@ -29,6 +32,6 @@ stdenv.mkDerivation rec {
     description = "Diablo build for modern operating systems";
     license = licenses.unlicense;
     maintainers = [ maintainers.karolchmist ];
-    platforms = platforms.linux ++ platforms.windows;
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;
   };
 }
```
