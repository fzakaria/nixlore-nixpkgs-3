From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.rpy2 doesn't install correctly
Date: Thu, 10 Nov 2016 22:35:50 +0000
Message-ID: <16485.c259828247@nixpkgs.nixlore.dev>
In-Reply-To: <16485@nixpkgs.nixlore.dev>
References: <16485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16485#issuecomment-259828247
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The readline issue can be fixed by sticking the following line before running the tests in `checkPhase`.

```
export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [ pkgs.readline ]}
```

But then the tests fail because of a broken encoding. Disabling tests seems like the right thing to do. The rpy2 code doesn't work for me because patchelf shrinks out `readline` later. You can fix with something ugly like this:

```
    postFixup = let rpath = stdenv.lib.makeLibraryPath (with pkgs; [
      readline R pcre lzma bzip2 zlib icu pkgs.gcc.cc.lib
    ]) + ":${pkgs.R}/lib/R/lib/"; in ''
      find $out -name '*.so' -exec patchelf --set-rpath "${rpath}" {} \;
    '';
```

but it'd also be interesting to know why patchelf shrinks out readline
