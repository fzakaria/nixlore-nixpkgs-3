From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Fri, 29 Dec 2017 22:58:39 +0000
Message-ID: <33060.rc159109825@nixpkgs.nixlore.dev>
In-Reply-To: <33060.rc159109697@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev> <33060.rc159109697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#discussion_r159109825
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -941,6 +942,35 @@ rec {
> [...]
> +    buildPhase = ''
> +      patchShebangs .
> +      sed -i "s/add_dependencies(\S\+ \S\+_track_api)//" CMakeLists.txt
> +
> +      clang_version=$(clang --version | head -1 | sed 's/clang version \(\S\+\).*/\1/')
> +      . ./lib/generate_sources ${llvm_39} $clang_version
> +
> +      cmake -DDOWNLOAD_CLANG=0 .

```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "color_coded-2017-10-30";
  src = fetchgit {
    url = "https://github.com/jeaye/color_coded";
    rev = "cb356b083362ea6f15bc690c5eb10b01326ad169";
    sha256 = "0l46ar1b3vy7gbrq2ic734vvw7zcvw6ar78zyhwz55h2lxfh89aq";
  };
  dependencies = [];
  buildInputs = [
    stdenv
    cmake
    lua
    ncurses
    zlib
    llvm
    llvmPackages.clang.cc
  ];
  cmakeFlags = [ "-DDOWNLOAD_CLANG=0" ];
  preConfigure = ''
    sed -i "s/add_dependencies(\S\+ \S\+_track_api)//" CMakeLists.txt
    clang_version=$(clang --version | head -1 | sed 's/clang version \(\S\+\).*/\1/')
    . ./lib/generate_sources ${llvm} $clang_version
  '';
  buildPhase = ''
    patchShebangs .
    make install
  '';
}
```
