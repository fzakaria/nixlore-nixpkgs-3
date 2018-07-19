From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-idris-package: add ipkgName
Date: Thu, 19 Jul 2018 18:32:28 +0000
Message-ID: <43735.rc203829412@nixpkgs.nixlore.dev>
In-Reply-To: <43735.rc203418426@nixpkgs.nixlore.dev>
References: <43735@nixpkgs.nixlore.dev> <43735.rc203418426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43735#discussion_r203829412
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
> @@ -29,22 +34,23 @@ stdenv.mkDerivation ({
> [...]
>    '';
>  
>    installPhase = ''
> -    idris --install *.ipkg --ibcsubdir $out/libs
> -    IDRIS_DOC_PATH=$out/doc idris --installdoc *.ipkg || true
> +    idris --install ${ipkgName}.ipkg --ibcsubdir $out/libs
> +    IDRIS_DOC_PATH=$out/doc idris --installdoc ${ipkgName}.ipkg || true
> +    ${extraInstallPhase}

Ah I figured it out with the help of @lheckemann: `build-idris-package` is supposed to be running these hooks. Like this:
```diff
diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
index 3ed1404fef7..8b298112e51 100644
--- a/pkgs/development/idris-modules/build-idris-package.nix
+++ b/pkgs/development/idris-modules/build-idris-package.nix
@@ -28,23 +28,31 @@ stdenv.mkDerivation ({
   # Some packages use the style
   # opts = -i ../../path/to/package
   # rather than the declarative pkgs attribute so we have to rewrite the path.
-  postPatch = ''
+  patchPhase = ''
+    runHook prePatch
     sed -i *.ipkg -e "/^opts/ s|-i \\.\\./|-i ${idris-with-packages}/libs/|g"
+    runHook postPatch
   '';
 
   buildPhase = ''
+    runHook preBuild
     idris --build *.ipkg
+    runHook postBuild
   '';
 
   checkPhase = ''
+    runHook preCheck
     if grep -q test *.ipkg; then
       idris --testpkg *.ipkg
     fi
+    runHook postCheck
   '';
 
   installPhase = ''
+    runHook preInstall
     idris --install *.ipkg --ibcsubdir $out/libs
     IDRIS_DOC_PATH=$out/doc idris --installdoc *.ipkg || true
+    runHook postInstall
   '';
 
 } // newAttrs)
```

Then `postInstall` will work and `extraPostInstall` isn't needed :)
