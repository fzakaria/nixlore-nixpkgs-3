From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathematica: fix library paths
Date: Wed, 19 Jul 2017 10:54:56 +0000
Message-ID: <27440.rc128214385@nixpkgs.nixlore.dev>
In-Reply-To: <27440.rc127646850@nixpkgs.nixlore.dev>
References: <27440@nixpkgs.nixlore.dev> <27440.rc127646850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27440#discussion_r128214385
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -93,6 +94,12 @@ stdenv.mkDerivation rec {
>  
>      echo "=== Running MathInstaller ==="
>      ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/Mathematica -silent
> +
> +    # Fix library paths

```fish
% pwd
/nix/store/zldjril1j51qy4zjz9442cgrhh3wvg4v-mathematica-11.1.1-ja/libexec/Mathematica/SystemFiles
% for dir in (find . -type d) 
      cd $dir
      for file in (find . -type f -perm -0100)
          ldd $file | rg "`ZLIB_1.2.9' not found"
      end
      prevd
  end
cd: The directory “./Formats” does not exist
cd: The directory “./Formats/PHPIni” does not exist
./libpangocairo-1.0.so.0: ./libz.so.1: version `ZLIB_1.2.9' not found (required by /nix/store/3ah3k65zwlfz1gjf0fxsv0ygz90b7g8i-libpng-apng-1.6.29/lib/libpng16.so.16)
./libpangoft2-1.0.so: ./libz.so.1: version `ZLIB_1.2.9' not found (required by /nix/store/3ah3k65zwlfz1gjf0fxsv0ygz90b7g8i-libpng-apng-1.6.29/lib/libpng16.so.16)
./libpangocairo-1.0.so: ./libz.so.1: version `ZLIB_1.2.9' not found (required by /nix/store/3ah3k65zwlfz1gjf0fxsv0ygz90b7g8i-libpng-apng-1.6.29/lib/libpng16.so.16)
./libpangoxft-1.0.so.0: ./libz.so.1: version `ZLIB_1.2.9' not found (required by /nix/store/3ah3k65zwlfz1gjf0fxsv0ygz90b7g8i-libpng-apng-1.6.29/lib/libpng16.so.16)
./libpangoxft-1.0.so: ./libz.so.1: version `ZLIB_1.2.9' not found (required by /nix/store/3ah3k65zwlfz1gjf0fxsv0ygz90b7g8i-libpng-apng-1.6.29/lib/libpng16.so.16)
./libpangoft2-1.0.so.0: ./libz.so.1: version `ZLIB_1.2.9' not found (required by /nix/store/3ah3k65zwlfz1gjf0fxsv0ygz90b7g8i-libpng-apng-1.6.29/lib/libpng16.so.16)
```
The above library files are located in `$out/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/`, which also has`libz.so.1` shipped with Mathematica.

I have confirmed that just deleting this `libz.so.1` works fine. Instead of lines 98-102:
```sh
    # Delete shipped libz
    case `uname -m` in
      i?86)
        zlib_dirs="Linux" ;;
      x86_64)
        zlib_dirs="Linux-x86-64 Linux" ;;
      armv?l)
        zlib_dirs="Linux-ARM" ;;
    esac
    if [ -n "''${zlib_dirs}" ]; then
      for dir in ''${zlib_dirs}; do
        rm $out/libexec/Mathematica/SystemFiles/Libraries/''${dir}/libz.so.1
      done
    fi

```
