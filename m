From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: 4.7.1 -> 4.7.3
Date: Tue, 15 Mar 2016 08:30:18 +0000
Message-ID: <13843.c196716525@nixpkgs.nixlore.dev>
In-Reply-To: <13843@nixpkgs.nixlore.dev>
References: <13843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13843#issuecomment-196716525
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 This caused a build error on hydra: https://hydra.nixos.org/build/33306016/nixlog/1/raw

```
/tmp/nix-build-kdevplatform-1.7.3.drv-0/kdevplatform-1.7.3/plugins/filetemplates/classidentifierpage.cpp:22:25: fatal error: ui_newclass.h: No such file or directory
 #include "ui_newclass.h"
                         ^
compilation terminated.
plugins/filetemplates/CMakeFiles/testfiletemplates.dir/build.make:134: recipe for target 'plugins/filetemplates/CMakeFiles/testfiletemplates.dir/classidentifierpage.cpp.o' failed
make[2]: *** [plugins/filetemplates/CMakeFiles/testfiletemplates.dir/classidentifierpage.cpp.o] Error 1
CMakeFiles/Makefile2:10309: recipe for target 'plugins/filetemplates/CMakeFiles/testfiletemplates.dir/all' failed
make[1]: *** [plugins/filetemplates/CMakeFiles/testfiletemplates.dir/all] Error 2
Makefile:138: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/igqclxd96635wz9y20czs89jbyzgph7j-kdevplatform-1.7.3.drv’ failed with exit code 2
```
