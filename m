From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Sat, 05 Oct 2019 06:43:36 +0000
Message-ID: <70372.rc331735667@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331693792@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331693792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331735667
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    ++ lib.optionals (assertsSupport) [ "--with-asserts" ]
> +    ++ lib.optionals (cyclopsSupport) [ "--with-cyclops" ]
> +  ;
> +  # only gaiafusion is a python executable that needs patchShebangs
> +  postInstall = (if pythonSupport then ''
> +    # We can't use patchShebangs because it will use bare bones $python/bin/python
> +    # and we need a python environment with pyyaml
> +    wrapProgram $out/bin/gaiafusion --prefix PYTHONPATH : $out/${python.sitePackages}:${pythonEnv}/${python.sitePackages}

Sounds like a good idea, I didn't know this existed. I wouldn't mind giving up upon the `pythonEnv` and use the dependencies straight in the inputs. However, whether I use a `pythonEnv` or not, the harder part is that the `$out/bin/gaiafusion` script requires the `$PYTHONPATH` to include gaia's python modules - those in `$out/${python.sitePackages}`.

I tried the following:

```patch
diff --git i/pkgs/development/libraries/gaia/default.nix w/pkgs/development/libraries/gaia/default.nix
index dcf44ec6ca4..5a060f5001b 100644
--- i/pkgs/development/libraries/gaia/default.nix
+++ w/pkgs/development/libraries/gaia/default.nix
@@ -36,26 +36,25 @@ stdenv.mkDerivation rec {
       --replace "/etc/init.d" "$out/etc/init.d"
   '';
 
-  # This is not exactly specified in upstream's README but it's needed by the
-  # resultings $out/bin/gaiafusion script
-  pythonEnv = (if pythonSupport then
-    python.withPackages(ps: with ps; [
-      pyyaml
-    ])
-  else null);
-
   nativeBuildInputs = [
     wafHook
     pkgconfig
     swig
     makeWrapper
-  ];
+  ]
+    # The gaiafusion binary inside $out/bin needs a shebangs patch, and
+    # wrapping with the appropriate $PYTHONPATH
+    ++ lib.optionals (pythonSupport) [ pythonPackages.wrapPython ]
+  ;
   buildInputs = [
     libyaml
     qt4
   ]
     ++ lib.optionals (pythonSupport) [
-      pythonEnv
+      pythonPackages.python
+      # This is not exactly specified in upstream's README but it's needed by the
+      # resulting $out/bin/gaiafusion script
+      pythonPackages.pyyaml
     ]
   ;
   wafConfigureFlags = [
@@ -65,12 +64,6 @@ stdenv.mkDerivation rec {
     ++ lib.optionals (assertsSupport) [ "--with-asserts" ]
     ++ lib.optionals (cyclopsSupport) [ "--with-cyclops" ]
   ;
-  # only gaiafusion is a python executable that needs patchShebangs
-  postInstall = lib.optionalString ''
-    # We can't use patchShebangs because it will use bare bones $python/bin/python
-    # and we need a python environment with pyyaml
-    wrapProgram $out/bin/gaiafusion --prefix PYTHONPATH : $out/${python.sitePackages}:${pythonEnv}/${python.sitePackages}
-  '';
 
   meta = with lib; {
     homepage = "https://github.com/MTG/gaia";
```

But `$out/bin/gaiafusion` comes out as if I had used a bare `patchShebangs` - it doesn't find gaia's modules.

I tried also using a `postInstall` including `wrapPythonPrograms` but then `$out/bin/gaiafusion` couldn't find `yaml`.

I tried also using `wrapPythonProgramsIn $out/bin/ $PYTHONPATH:$out/${pythonPackages.python.sitePackages}` but then `$out/bin/gaiafusion` couldn't find gaia's modules as well.

I noticed that the shell function `wrapPythonProgramsIn` doesn't send `$PYTHONPATH` to `wrapProgram`. See:

https://github.com/NixOS/nixpkgs/blob/a3f24daa7bc52767e15b5476d6c6b4165db5ee39/pkgs/development/interpreters/python/wrap.sh#L71-L77

I'd expect that shell array to include:

```
--prefix PYTHONPATH : "$program_PYTHONPATH"
```

I tried adding these strings to the array but that turned out to trigger a massive rebuild of almost every package so I gave up. I did try to use `makeWrapperArgs` in the derivation:

```nix
  makeWrapperArgs = [
    "--prefix" "PYTHONPATH" ":" "$program_PYTHONPATH"
  ];
```

Hoping `wrapPythonProgramsIn` will consider it when writing `wrapProgram`. But then `$out/bin/gaiafusion` didn't find gaia's modules as well :disappointed:.

It's kind of disappointing none of these shell functions work and that I have to use the good old `wrapProgram` my self. It's not that bad TBH, but it's not as elegant as well.
