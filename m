From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minuet fails to build
Date: Thu, 03 Jan 2019 19:07:20 +0000
Message-ID: <53340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53340
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The KDE application Minuet cannot be built and installed.

```
[ 39%] Generating qml_SheetMusicView_SheetMusicView_qml.cpp
/nix/store/can00lfiynqkbsdkkmgp6qg8p8w92cxa-bash-4.4-p23/bin/bash: /bin/qmlcachegen: No such file or directory
/nix/store/can00lfiynqkbsdkkmgp6qg8p8w92cxa-bash-4.4-p23/bin/bash: /bin/qmlcachegen: No such file or directory
make[2]: *** [src/app/CMakeFiles/minuet.dir/build.make:130: src/app/qmlcache_loader.cpp] Error 127
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [src/app/CMakeFiles/minuet.dir/build.make:62: src/app/qml_ExerciseView_qml.cpp] Error 127
/nix/store/can00lfiynqkbsdkkmgp6qg8p8w92cxa-bash-4.4-p23/bin/bash: /bin/qmlcachegen: No such file or directory
make[2]: *** [src/app/CMakeFiles/minuet.dir/build.make:74: src/app/qml_SheetMusicView_Sequence_qml.cpp] Error 127
/nix/store/can00lfiynqkbsdkkmgp6qg8p8w92cxa-bash-4.4-p23/bin/bash: /bin/qmlcachegen: No such file or directory
/nix/store/can00lfiynqkbsdkkmgp6qg8p8w92cxa-bash-4.4-p23/bin/bash: /bin/qmlcachegen: No such file or directory
[ 41%] Generating qml_PianoView_Octave_qml.cpp
make[2]: *** [src/app/CMakeFiles/minuet.dir/build.make:78: src/app/qml_SheetMusicView_SheetMusicView_qml.cpp] Error 127
make[2]: *** [src/app/CMakeFiles/minuet.dir/build.make:70: src/app/qml_MinuetMenuContainer_qml.cpp] Error 127
[ 42%] Generating qml_Main_qml.cpp
/nix/store/can00lfiynqkbsdkkmgp6qg8p8w92cxa-bash-4.4-p23/bin/bash: /bin/qmlcachegen: No such file or directory
make[2]: *** [src/app/CMakeFiles/minuet.dir/build.make:66: src/app/qml_PianoView_Octave_qml.cpp] Error 127
/nix/store/can00lfiynqkbsdkkmgp6qg8p8w92cxa-bash-4.4-p23/bin/bash: /bin/qmlcachegen: No such file or directory
make[2]: *** [src/app/CMakeFiles/minuet.dir/build.make:82: src/app/qml_Main_qml.cpp] Error 127
make[1]: *** [CMakeFiles/Makefile2:777: src/app/CMakeFiles/minuet.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 44%] Building CXX object src/plugins/fluidsynthsoundcontroller/CMakeFiles/minuetfluidsynthsoundcontroller.dir/fluidsynthsoundcontroller.cpp.o
[ 45%] Building CXX object src/plugins/fluidsynthsoundcontroller/CMakeFiles/minuetfluidsynthsoundcontroller.dir/minuetfluidsynthsoundcontroller_autogen/mocs_compilation.cpp.o
[ 47%] Linking CXX shared module minuetfluidsynthsoundcontroller.so
[ 47%] Built target minuetfluidsynthsoundcontroller
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/v7wk21fkpnhih7csrsgyinfs40m2zj95-minuet-18.12.0.drv' failed with exit code 2
error: build of '/nix/store/v7wk21fkpnhih7csrsgyinfs40m2zj95-minuet-18.12.0.drv' failed
```


### Steps to reproduce

`$ nix-env -i minuet`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.8, NixOS, 19.03pre164715.201d739b0ff (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53340
