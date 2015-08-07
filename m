From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvmlite: init at 0.6.0 - work in progress
Date: Fri, 07 Aug 2015 17:47:13 +0000
Message-ID: <8708.c128776343@nixpkgs.nixlore.dev>
In-Reply-To: <8708@nixpkgs.nixlore.dev>
References: <8708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8708#issuecomment-128776343
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I tried with makeFlags was completely wrong.

Using now

``` nix
  llvmlite = buildPythonPackage rec {
    name = "llvmlite-${version}";
    version = "0.6.0";

    src = pkgs.fetchurl { 
      url = "https://pypi.python.org/packages/source/l/llvmlite/${name}.tar.gz";
      sha256 = "0ed6bbf850578dc99c06be3060a1067ea4993474392137760d1c020f7188a236";
    };

    propagatedBuildInputs = with self; [ pkgs.llvm ];

    # set directory containing llvm-config binary    
    buildPhase = ''
      export LLVM_CONFIG=${pkgs.llvm}/bin/llvm-config
      export C_INCLUDE_PATH=C_INCLUDE_PATH:${pkgs.llvm}/include/
      ${self.python.executable} setup.py build
    '';

    meta = {
      description = "A lightweight LLVM python binding for writing JIT compilers";
      homepage = "http://llvmlite.pydata.org/";
      license = licenses.bsd2;
    };
  };


  numba = buildPythonPackage rec {
    version = "0.20.0";
    name = "numba-${version}";

    src = pkgs.fetchurl {
      url = "https://pypi.python.org/packages/source/n/numba/${name}.tar.gz"
      sha256 = "6e26608bd8ce42dc513f129040e8258a66e0a6ebdfbd0376b31c80f26976a7f2";      
    };

    propagatedBuildInputs = with self; [numpy llvmlite argparse];

    meta = {
      homepage = http://numba.pydata.org/;
      license = licenses.bsd2;
      description = "Compiling Python code using LLVM";
    };
  };
```

and unfortunately still unable to find the headers. LLVM_CONFIG is set correctly.
