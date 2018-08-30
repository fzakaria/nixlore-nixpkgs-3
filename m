From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Thu, 30 Aug 2018 07:02:51 +0000
Message-ID: <45682.rc213922510@nixpkgs.nixlore.dev>
In-Reply-To: <45682.rc213851738@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev> <45682.rc213851738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#discussion_r213922510
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,22 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0cjsyn681xsg89lirlll5pqlsqg2vnk1278iiicmzjy2a2v8x7zq";
>    };
>  
>    outputs = [ "bin" "out" "dev" ];
>  
> -  buildInputs = [ cmake unzip ] ++ lib.optional stdenv.isDarwin boost;
> +  nativeBuildInputs = [ cmake pkgconfig git ];

If I try to remove git, I get
```
CMake Error at /nix/store/48jl65nlh1msp8yi4apbj7czp1dr978k-cmake-3.11.2/share/cmake-3.11/Modules/FindPackageHandleStandardArgs.cmake:137 (message):
  Could NOT find Git (missing: GIT_EXECUTABLE)
Call Stack (most recent call first):
  /nix/store/48jl65nlh1msp8yi4apbj7czp1dr978k-cmake-3.11.2/share/cmake-3.11/Modules/FindPackageHandleStandardArgs.cmake:378 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/48jl65nlh1msp8yi4apbj7czp1dr978k-cmake-3.11.2/share/cmake-3.11/Modules/FindGit.cmake:83 (find_package_handle_standard_args)
  CMakeLists.txt:339 (find_package)
```
It looks like git is being used as a glorified patch command:
```
find_package(Git REQUIRED) ## in order to apply patch (for crossplateform 
compatibility)
        ExternalProject_Add(tinyxml
            URL             ${TINYXML_ZIPFILE}
            SOURCE_DIR      ${TINYXML_SOURCE_DIR}/tinyxml
            PATCH_COMMAND   ${GIT_EXECUTABLE} apply --ignore-whitespace ${TINYXML_
PATCHFILE}
```
I've added a todo.
