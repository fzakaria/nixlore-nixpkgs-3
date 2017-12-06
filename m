From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Wed, 06 Dec 2017 09:33:47 +0000
Message-ID: <30473.c349584410@nixpkgs.nixlore.dev>
In-Reply-To: <30473@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#issuecomment-349584410
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried enabling pygccxml tests but it proved kinda hard, environment variables are not useful so one needs to generate a file and the include_paths is checked so that `-isystem $(echo -n /nix/store/x3wnjni3my5r8d8vpja3qsygvg4bcbgl-gcc-6.4.0/include/c++/*) -isystem $(echo -n /nix/store/x3wnjni3my5r8d8vpja3qsygvg4bcbgl-gcc-6.4.0/include/c++/*)/$(/nix/store/x3wnjni3my5r8d8vpja3qsygvg4bcbgl-gcc-6.4.0/bin/gcc -dumpmachine)` is not ok.

Meanwhile it would be cool if it could be merged without the tests as I need it for my work.

PS: Here is what I had in my attempt to enable tests (for my future self or anyone interested in taking over)
```
  xml_generator = writeText "xml_generator.cfg" ''
    [xml_generator]
    # Specify which xml generator you want to use "castxml" or "gccxml"
    # "castxml is the default"
    xml_generator=castxml
    # Path to castxml or gccxml executable file
    xml_generator_path=${castxml}/bin/castxml
    # Set the path to the compiler (for example "/usr/bin/gcc") for CastXML
    compiler_path=${llvmPackages.clang-unwrapped}/bin/clang++
    # Gccxml working directory - optional, could be set to your source code directory
    working_directory=
    # Additional include directories, as list of paths ["path1/file1.h", "path2/file2.h", ...]
    include_paths=
    # You can explicitly set what compiler it should emulate (for GCCXML)
    # Valid options are: g++, msvc6, msvc7, msvc71, msvc8, cl.
    compiler=
    # Keep xml files after errors (useful for debugging)
    keep_xml=1

    '';

  checkPhase = ''
    # export CFLAGS="-I${llvmPackages.clang-unwrapped.out}/lib/clang/4.0.1/include"
 # - if [[ $CPPSTD == "-std=c++14" ]]; then
 #      mv unittests/configs/travis_std14.cfg unittests/xml_generator.cfg;
# fi
    # echo $CFLAGS
    cp ${xml_generator} unittests/xml_generator.cfg
    python3 -m unittests.test_all
  '';
debug  checkInputs = [which sphinx llvmPackages.libcxxClang pycodestyle llvmPackages.clang-unwrapped];
```
