From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Mon, 07 Nov 2016 23:47:41 +0000
Message-ID: <16540.c259001022@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-259001022
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grp Awesome! I can't believe I missed that. We are already packaging that git repo anyway.

But right now, I'm just going to try to disable pkill so we can get something working without modifying the Darwin stdenv.

The builder gets pretty far now but still fails on locale.cc:
```
/nix/store/4lvhalpyvcgl5g12w6ymq8wdggdp64nm-nixpkgs.xctoolchain/usr/bin/clang -x c++ -arch x86_64 -isysroot /nix/store/n9dbwi7vq971gn32jznm2pabafabr9zc-nix.nixpkgs.sdk -fmessage-length=0 -fdiagnostics-show-note-include-stack -fmacro-backtrace-limit=0 -fasm-blocks -fstrict-aliasing -fpascal-strings -Os -g -Wno-trigraphs -Wno-empty-body -Winfinite-recursion -Wdeprecated-declarations -Wno-missing-field-initializers -Wnewline-eof -Wno-missing-prototypes -Wswitch -Wno-four-char-constants -Wno-conversion -Wno-bool-conversion -Wno-constant-conversion -Wno-enum-conversion -Wno-int-conversion -Wno-sign-conversion -Wno-shorten-64-to-32 -Wno-missing-braces -Wparentheses -Wno-shadow -Wuninitialized -Wunknown-pragmas -Wunused-function -Wunused-label -Wno-unused-parameter -Wunused-value -Wunused-variable -Wno-c++11-extensions -Wno-exit-time-destructors -Winvalid-offsetof -Wno-overloaded-virtual -Wno-non-virtual-dtor -Wno-move -I./adv_cmds-brxplvifngslsmbcffcorvztaldp/Build/Products/Release-/include -I./adv_cmds-brxplvifngslsmbcffcorvztaldp/Build/Intermediates/adv_cmds.build/Release-/locale.build/DerivedSources/x86_64 -I./adv_cmds-brxplvifngslsmbcffcorvztaldp/Build/Intermediates/adv_cmds.build/Release-/locale.build/DerivedSources -F./adv_cmds-brxplvifngslsmbcffcorvztaldp/Build/Products/Release- -MMD -MT dependencies -MF ./adv_cmds-brxplvifngslsmbcffcorvztaldp/Build/Intermediates/adv_cmds.build/Release-/locale.build/Objects-normal/x86_64/locale.d -c /private/var/folders/l4/v2k_52x55r3_bf4cty3g4bg00000gn/T/nix-build-adv_cmds.drv-15/adv_cmds-163/locale/locale.cc -o ./adv_cmds-brxplvifngslsmbcffcorvztaldp/Build/Intermediates/adv_cmds.build/Release-/locale.build/Objects-normal/x86_64/locale.o
/private/var/folders/l4/v2k_52x55r3_bf4cty3g4bg00000gn/T/nix-build-adv_cmds.drv-15/adv_cmds-163/locale/locale.cc:1:10: fatal error: 'iostream' file not found
#include <iostream>
         ^
1 error generated.
```
@copumpkin this seems very similar to #18729. I can't figure out anyway past it though.  This is the first c++ file so that is probably why it is choking there.
