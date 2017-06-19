From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building python3Packages.protobuf3_2 on OS X fails due to string include
Date: Mon, 19 Jun 2017 08:51:38 +0000
Message-ID: <26531.c309378509@nixpkgs.nixlore.dev>
In-Reply-To: <26531@nixpkgs.nixlore.dev>
References: <26531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26531#issuecomment-309378509
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a look at the python setup tools: The relevant line is (rather: appears to be, I haven't tested this) https://github.com/python/cpython/blob/master/Lib/distutils/unixccompiler.py#L58:
```
    executables = {'preprocessor' : None,
                   'compiler'     : ["cc"],
                   'compiler_so'  : ["cc"],
                   'compiler_cxx' : ["cc"], // <- here
                   'linker_so'    : ["cc", "-shared"],
                   'linker_exe'   : ["cc"],
                   'archiver'     : ["ar", "-cr"],
                   'ranlib'       : None,
                  }
```
which causes C++ source files to be compile with `$CC`. Not sure whether this is the right or wrong thing to do...

I see two reasonable ways to fix this bug, in a more principled way than #26606:

1. fix python distutils to compile C++ files using `$CXX`
2. fix nixpkg `clang-wrapper/bin/cc` to treat `cc` like `c++` with respect to `$cppInclude` and friends

If 1. is the right thing to do, it might still be nice to work around the bug in another way for now.
