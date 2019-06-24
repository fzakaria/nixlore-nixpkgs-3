From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boost 1.70 cmake config broken
Date: Mon, 24 Jun 2019 22:47:24 +0000
Message-ID: <63104.c505209586@nixpkgs.nixlore.dev>
In-Reply-To: <63104@nixpkgs.nixlore.dev>
References: <63104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63104#issuecomment-505209586
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this allowed to get me a step further:

```
    myBoost = pkgs.boost170.overrideAttrs (attrs: {
      postFixup = ''
        # Make boost header paths relative so that they are not runtime dependencies
        cd ''${!outputDev} && find include \( -name '*.hpp' -or -name '*.h' -or -name '*.ipp' \) \
        -exec sed '1s/^\xef\xbb\xbf//;1i#line 1 "{}"' -i '{}' \;
        '';
      postInstall = ''
        echo "''${!outputDev}/lib/cmake/"*/*.cmake > $out/foo
        echo "''${!outputLib}/lib/cmake/"*/*.cmake >> $out/foo
        for file in "''${!outputLib}/lib/cmake/"*/*.cmake; do
          substituteInPlace $file \
            --replace "get_filename_component(_BOOST_CMAKEDIR" "get_filename_component(_BOOST_CMAKEDIR "''${!outputDev}/lib/cmake/" ABSOLUTE)#"   \
            --replace "get_filename_component(_BOOST_INCLUDEDIR" "get_filename_component(_BOOST_INCLUDEDIR "''${!outputDev}/include/" ABSOLUTE)#" \
            --replace "get_filename_component(_BOOST_LIBDIR" "get_filename_component(_BOOST_LIBDIR "''${!outputLib}/lib/" ABSOLUTE)#"
        done
        '';
    });
    myFmt = pkgs.fmt.overrideAttrs (attrs: {
      outputs = [ "out" ];
      cmakeFlags = [
        "-DFMT_TEST=FALSE"
        "-DBUILD_SHARED_LIBS=TRUE"
      ];
    });
```

Looks like in `postInstall` the files are still in `$out`.

Am I right that `${!outputDev}` should be preferred over `$dev` so that people can merge `out` and `dev` if needed by doing:

```
outputDev = "out";
```

?

I still have a problem with `unit_test_framework`, but I suspect that's because I need also the static version of it...
