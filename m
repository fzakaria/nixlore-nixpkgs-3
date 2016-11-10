From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 20:50:35 +0000
Message-ID: <16540.rc87482755@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87395137@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87395137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87482755
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
> @@ -39,5 +39,6 @@ in stdenv.mkDerivation rec {
>      rmdir $out/usr
>    '';
>  
> -  buildInputs = [ cmake zlib libxml2 libpng CoreServices CoreGraphics ImageIO ];
> -}
> \ No newline at end of file
> +  buildInputs = [ cmake zlib libxml2 libpng ninja ]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices CoreGraphics ImageIO ];

So for example "basic_cmds" will fail with this:
```
    /nix/store/rfzsjjklrp3kw4l8b06jz8f30ddghxf2-nixpkgs.xctoolchain/usr/bin/clang -x c -arch x86_64 -isysroot /nix/store/f9phbmvnwfsmp797p1vbj7xpi928d0w5-nix.nixpkgs.sdk -fmessage-length=0 -fdiagnostics-show-note-include-stack -fmacro-backtrace-limit=0 -fasm-blocks -fstrict-aliasing -fpascal-strings -Os -g -Wno-trigraphs -Wno-empty-body -Winfinite-recursion -Wdeprecated-declarations -Wno-missing-field-initializers -Wno-newline-eof -Wno-missing-prototypes -Wpointer-sign -Wno-return-type -Wswitch -Wno-four-char-constants -Wno-conversion -Wno-bool-conversion -Wno-constant-conversion -Wno-enum-conversion -Wno-int-conversion -Wno-sign-conversion -Wno-shorten-64-to-32 -Wno-missing-braces -Wparentheses -Wno-shadow -Wno-uninitialized -Wno-unknown-pragmas -Wno-unused-function -Wno-unused-label -Wno-unused-parameter -Wunused-value -Wno-unused-variable -I./basic_cmds-cnlhhgwxelhhebfdskrslcepmqdd/Build/Products/Release/include -I./basic_cmds-cnlhhgwxelhhebfdskrslcepmqdd/Build/Intermediates/basic_cmds.build/Release/write.build/DerivedSources/x86_64 -I./basic_cmds-cnlhhgwxelhhebfdskrslcepmqdd/Build/Intermediates/basic_cmds.build/Release/write.build/DerivedSources -F./basic_cmds-cnlhhgwxelhhebfdskrslcepmqdd/Build/Products/Release -MMD -MT dependencies -MF ./basic_cmds-cnlhhgwxelhhebfdskrslcepmqdd/Build/Intermediates/basic_cmds.build/Release/write.build/Objects-normal/x86_64/write.d -c /tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c -o ./basic_cmds-cnlhhgwxelhhebfdskrslcepmqdd/Build/Intermediates/basic_cmds.build/Release/write.build/Objects-normal/x86_64/write.o

clang-3.7: warning: argument unused during compilation: '-arch x86_64'
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:39:1: error: unknown type name '__unused'
__unused static const char copyright[] =
^
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:39:10: error: expected identifier or '('
__unused static const char copyright[] =
         ^
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:50:9: error: expected parameter declarator
__RCSID("$FreeBSD: src/usr.bin/write/write.c,v 1.17 2002/09/04 23:29:09 dwmalone Exp $");
        ^
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:50:9: error: expected ')'
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:50:8: note: to match this '('
__RCSID("$FreeBSD: src/usr.bin/write/write.c,v 1.17 2002/09/04 23:29:09 dwmalone Exp $");
       ^
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:50:1: warning: type specifier missing, defaults to 'int' [-Wimplicit-int]
__RCSID("$FreeBSD: src/usr.bin/write/write.c,v 1.17 2002/09/04 23:29:09 dwmalone Exp $");
^
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:198:10: warning: implicitly declaring library function 'strlcpy' with type 'unsigned long (char *, const char *, unsigned long)'
                        (void)strlcpy(atty, u->ut_line, sizeof(atty));
                              ^
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:198:10: note: include the header <string.h> or explicitly provide a declaration for 'strlcpy'
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:280:8: warning: implicit declaration of function 'time' is invalid in C99 [-Wimplicit-function-declaration]
        now = time((time_t *)NULL);
              ^
/tmp/nix-build-basic_cmds-osx-10.11.6.drv-0/basic_cmds-55/write/write.c:281:9: warning: implicit declaration of function 'ctime' is invalid in C99 [-Wimplicit-function-declaration]
        nows = ctime(&now);
               ^
4 warnings and 4 errors generated.
```
