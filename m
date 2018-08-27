From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Mon, 27 Aug 2018 11:12:46 +0000
Message-ID: <45662.c416193370@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-416193370
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pygobject3` is basically just a loader that tries to load whatever imported from `gi.repository` module. It looks the modules up in `GI_TYPELIB_PATH` environment variable. `gobjectIntrospection` package has a setup hook that sets the path from dependencies listed in `buildInputs` (or `-p` flags for `nix-shell`).

Using `nix-shell` is recommended for REPLs for testing libraries and you can do something like the following:

```
nix-shell -p 'python3.withPackages (p: [p.pygobject3])' -p gtk3 -p gobjectIntrospection --run python
```

If you really want to have the REPL installed, you will need to make the environment variable available at run-time – either by manually creating a wrapper script:

```nix
(writeScriptBin "python-with-gtk" ''
  #!/bin/sh
  export GI_TYPELIB_PATH=${lib.makeSearchPathOutput "lib" "lib/girepository-1.0" [ gtk3 pango gdk_pixbuf ]} # some others typelibs might be needed
  ${python3.withPackages (p: [p.pygobject3])}/bin/python
'')
```

or better, letting `gobjectIntrospection` populate the variable:


```nix
(runCommand "python-with-gtk" {
    buildInputs = [ gtk3 ];
    nativeBuildInputs = [ gobjectIntrospection ];
  }  ''
  echo "#!/bin/sh" >> $out/bin/python-with-gtk
  echo "export GI_TYPELIB_PATH=$GI_TYPELIB_PATH" >> $out/bin/python-with-gtk
  echo "${python3.withPackages (p: [p.pygobject3])}/bin/python \"\$@\"" >> $out/bin/python-with-gtk
  chmod +x $out/bin/python-with-gtk
'')
```

or even better, letting `wrapGAppsHook` create the script for you:

```nix
(runCommand "python-with-gtk" {
    buildInputs = [ gtk3 ];
    nativeBuildInputs = [ gobjectIntrospection wrapGAppsHook ];
  } ''
  mkdir -p $out/bin
  cp ${python3.withPackages (p: [p.pygobject3])}/bin/python $out/bin/python-with-gtk
  wrapGAppsHook
'')
```

See the following files for deeper understanding what is happening here:
* https://github.com/NixOS/nixpkgs/blob/718ee42eb974c52e0e0c7b56c70cd7dabcaf09b7/pkgs/build-support/trivial-builders.nix
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gobject-introspection/setup-hook.sh
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
