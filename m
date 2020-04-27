From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: unbreak on OS X
Date: Mon, 27 Apr 2020 22:30:17 +0000
Message-ID: <86151.rc416193410@nixpkgs.nixlore.dev>
In-Reply-To: <86151.patch.8a44204678e7@nixpkgs.nixlore.dev>
References: <86151@nixpkgs.nixlore.dev> <86151.patch.8a44204678e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86151#discussion_r416193410
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
>      ++ optional enablePython [ "-DVTK_WRAP_PYTHON:BOOL=ON" ];
>  
>    postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
> -    sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-7.0|' ./Parallel/Core/CMakeLists.txt
> +    sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-7.1|' ./Parallel/Core/CMakeLists.txt

```suggestion
    sed -i 's|COMMAND vtkHashSource|COMMAND "DYLD_LIBRARY_PATH=''${VTK_BINARY_DIR}/lib" ''${VTK_BINARY_DIR}/bin/vtkHashSource-${majorVersion}|' ./Parallel/Core/CMakeLists.txt
```
