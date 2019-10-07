From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gaia: init at 2.4.5
Date: Mon, 07 Oct 2019 04:03:21 +0000
Message-ID: <70372.rc331839377@nixpkgs.nixlore.dev>
In-Reply-To: <70372.rc331693792@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev> <70372.rc331693792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372#discussion_r331839377
X-GitHub-Login: aszlig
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

Ah, I should have been more clear on this, here is a diff of it working:

```diff
diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
index 7565ee7a06e..9367792e06c 100644
--- a/pkgs/development/libraries/gaia/default.nix
+++ b/pkgs/development/libraries/gaia/default.nix
@@ -36,41 +36,23 @@ stdenv.mkDerivation rec {
       --replace "/etc/init.d" "$out/etc/init.d"
   '';
 
-  # This is not exactly specified in upstream's README but it's needed by the
-  # resulting $out/bin/gaiafusion script
-  pythonEnv = (if pythonSupport then
-    pythonPackages.python.withPackages(ps: with ps; [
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
-  buildInputs = [
-    libyaml
-    qt4
-  ]
-    ++ lib.optionals (pythonSupport) [
-      pythonEnv
-    ]
-  ;
-  wafConfigureFlags = [
-  ]
-    ++ lib.optionals (pythonSupport) [ "--with-python-bindings" ]
-    ++ lib.optionals (stlfacadeSupport) [ "--with-stlfacade" ]
-    ++ lib.optionals (assertsSupport) [ "--with-asserts" ]
-    ++ lib.optionals (cyclopsSupport) [ "--with-cyclops" ]
-  ;
-  # only gaiafusion is a python executable that needs patchShebangs
-  postInstall = lib.optionalString (pythonSupport) ''
-    # We can't use patchShebangs because it will use bare bones $python/bin/python
-    # and we need a python environment with pyyaml
-    wrapProgram $out/bin/gaiafusion --prefix PYTHONPATH : $out/${pythonPackages.python.sitePackages}:${pythonEnv}/${pythonPackages.python.sitePackages}
-  '';
+  ] ++ lib.optional pythonSupport pythonPackages.wrapPython;
+
+  buildInputs = [ libyaml qt4 ];
+
+  propagatedBuildInputs = lib.optional pythonSupport pythonPackages.pyyaml;
+
+  wafConfigureFlags = lib.optional pythonSupport "--with-python-bindings"
+                   ++ lib.optional stlfacadeSupport "--with-stlfacade"
+                   ++ lib.optional assertsSupport "--with-asserts"
+                   ++ lib.optional cyclopsSupport "--with-cyclops";
+
+  postFixup = "wrapPythonPrograms";
 
   meta = with lib; {
     homepage = "https://github.com/MTG/gaia";
```

The point here is that wrapping Python programs is only done automatically if you actually use the `buildPython*` functions. What's different in the above is the additional `postFixup` hook that's calling `wrapPythonPrograms`, which then will add all Python inputs in `propagatedBuildInputs` to the corresponding executables.
