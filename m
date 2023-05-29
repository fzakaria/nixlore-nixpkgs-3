From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet cannot find libX11.so.6
Date: Mon, 29 May 2023 11:28:12 +0000
Message-ID: <61229.c1567008418@nixpkgs.nixlore.dev>
In-Reply-To: <61229@nixpkgs.nixlore.dev>
References: <61229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61229#issuecomment-1567008418
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running on NixOS, dotnet programs can find native dependencies in the standard paths (`/usr/lib` etc), and that's why you have to set `LD_LIBRARY_PATH`. 

If packaginging for `nixpkgs`, use `buildDotnetModule` and set the `runtimeDeps` attribute. This will ensure the libraries set in `runtimeDeps` will be visible to the built package (it sets `LD_LIBRARY_PATH` in a wrapper script under the hood).

If working on a package in a `shell.nix` environment, you can set `LD_LIBRARY_PATH` using `shellHook`:

```
pkgs.mkShell {
  buildInputs = with pkgs; [ dotnet-sdk ];
  shellHook = ''
    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${
      with pkgs;
      lib.makeLibraryPath [ libGL xorg.libX11 xorg.libXi ]
    }"
  '';
};
```

Hope this helps, I'll close this issue now since this isnt an actual bug in dotnet or its nix packaging.
