From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing symbols to cpp template instantiation
Date: Sun, 06 Jan 2019 16:21:43 +0000
Message-ID: <28896.c451754320@nixpkgs.nixlore.dev>
In-Reply-To: <28896@nixpkgs.nixlore.dev>
References: <28896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28896#issuecomment-451754320
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a failing test package, it can be clearly seen that both tests use the same gcc package and compile exactly the same.
```
{
  stdenv,
  writeText,
  gcc,
  which
}:

let

  cppbc = writeText "cppb.cpp" ''
    /******************************************/
    // https://issues.dlang.org/show_bug.cgi?id=15372

    template <typename T>
    int foo15372(int value)
    {
        return value;
    }

    void test15372b()
    {
        int t = foo15372<int>(1);
    }
  '';

in

stdenv.mkDerivation rec {
  name = "testcompile-1";
  phases = "installPhase";

  buildInputs = [ which gcc ];

  installPhase = ''
    mkdir $out
    cd $out
    pwd
    ${gcc}/bin/gcc --version
    echo ${gcc}/bin/gcc
    ${gcc}/bin/gcc -c ${cppbc} -o $out/test.o
    readelf -sW $out/test.o | grep foo15372
  '';
}


```
