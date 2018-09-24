From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape, libreoffice-still: fixup to avoid needing to use old poppler
Date: Mon, 24 Sep 2018 04:18:34 +0000
Message-ID: <47261.c423874027@nixpkgs.nixlore.dev>
In-Reply-To: <47261@nixpkgs.nixlore.dev>
References: <47261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47261#issuecomment-423874027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47261&attempt_id=c1b34786-4fd7-4e64-91f5-71069f33df23)

Attempted: inkscape

The following builds were skipped because they don't evaluate on x86_64-darwin: libreoffice-still

Partial log (click to expand)
```
                             ^
/tmp/nix-build-inkscape-0.92.3.drv-0/inkscape-0.92.3/src/extension/internal/pdfinput/pdf-parser.cpp:2734:9: error: cannot initialize a variable of type 'char *' with an rvalue of type 'const char *'
  char *name = args[0].getName();
        ^      ~~~~~~~~~~~~~~~~~
5 errors generated.
make[2]: *** [src/CMakeFiles/inkscape_base.dir/build.make:1591: src/CMakeFiles/inkscape_base.dir/extension/internal/pdfinput/pdf-parser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:700: src/CMakeFiles/inkscape_base.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/fz2jm18jdiz62fg9iwqhxcar9gc3hav9-inkscape-0.92.3.drv' failed with exit code 2
error: build of '/nix/store/fz2jm18jdiz62fg9iwqhxcar9gc3hav9-inkscape-0.92.3.drv' failed
```
