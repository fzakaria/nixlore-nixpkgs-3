From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: cross-build
Date: Mon, 07 Jan 2019 21:07:45 +0000
Message-ID: <51831.c452082162@nixpkgs.nixlore.dev>
In-Reply-To: <51831@nixpkgs.nixlore.dev>
References: <51831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51831#issuecomment-452082162
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the radare2-cutter build:
```
In file included from /nix/store/5wbr8krll8l03kcb6ibhfyshz5mbr2hy-radare2-2018-10-07/include/libr/r_core.h:8:0,
                 from Cutter.h:4,
                 from MainWindow.h:6,
                 from CutterApplication.h:8,
                 from Main.cpp:2:
/nix/store/5wbr8krll8l03kcb6ibhfyshz5mbr2hy-radare2-2018-10-07/include/libr/r_magic.h:20:10: fatal error: magic.h: No such file or directory
 #include <magic.h>
          ^~~~~~~~~
compilation terminated.
make: *** [Makefile:2041: Main.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from /nix/store/5wbr8krll8l03kcb6ibhfyshz5mbr2hy-radare2-2018-10-07/include/libr/r_core.h:8:0,
                 from ./Cutter.h:4,
                 from utils/Configuration.h:6,
                 from Cutter.cpp:8:
/nix/store/5wbr8krll8l03kcb6ibhfyshz5mbr2hy-radare2-2018-10-07/include/libr/r_magic.h:20:10: fatal error: magic.h: No such file or directory
 #include <magic.h>
          ^~~~~~~~~
compilation terminated.
make: *** [Makefile:2050: Cutter.o] Error 1
In file included from /nix/store/5wbr8krll8l03kcb6ibhfyshz5mbr2hy-radare2-2018-10-07/include/libr/r_core.h:8:0,
                 from ./Cutter.h:4,
                 from ./utils/Configuration.h:6,
                 from utils/RichTextPainter.cpp:4:
/nix/store/5wbr8krll8l03kcb6ibhfyshz5mbr2hy-radare2-2018-10-07/include/libr/r_magic.h:20:10: fatal error: magic.h: No such file or directory
 #include <magic.h>
          ^~~~~~~~~
compilation terminated.
make: *** [Makefile:2072: RichTextPainter.o] Error 1
In file included from /nix/store/5wbr8krll8l03kcb6ibhfyshz5mbr2hy-radare2-2018-10-07/include/libr/r_core.h:8:0,
                 from ./Cutter.h:4,
                 from ./widgets/GraphView.h:16,
                 from widgets/DisassemblerGraphView.h:11,
                 from widgets/DisassemblerGraphView.cpp:1:
/nix/store/5wbr8krll8l03kcb6ibhfyshz5mbr2hy-radare2-2018-10-07/include/libr/r_magic.h:20:10: fatal error: magic.h: No such file or directory
 #include <magic.h>
          ^~~~~~~~~
compilation terminated.
make: *** [Makefile:2064: DisassemblerGraphView.o] Error 1
builder for '/nix/store/vhj3yv30qzyn7kag6sw62zpw1sfkamcs-radare2-cutter-1.7.2.drv' failed with exit code 2
error: build of '/nix/store/vhj3yv30qzyn7kag6sw62zpw1sfkamcs-radare2-cutter-1.7.2.drv' failed
```
