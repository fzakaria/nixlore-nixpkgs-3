From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solarus: 1.5.3 -> 1.6.0
Date: Sun, 30 Dec 2018 22:38:00 +0000
Message-ID: <52773.c450591569@nixpkgs.nixlore.dev>
In-Reply-To: <52773@nixpkgs.nixlore.dev>
References: <52773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52773#issuecomment-450591569
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an update for `solarus-quest-editor` too but that fails to build with
```
[ 19%] Generating solarus_editor_es.qm
Updating '/build/source/build/solarus_editor_es.qm'...
    Generated 948 translation(s) (948 finished and 0 unfinished)
Scanning dependencies of target solarus-quest-editor
[ 20%] Building CXX object CMakeFiles/solarus-quest-editor.dir/src/entities/block.cpp.o
In file included from /nix/store/jh9gbb71rbw6dbsl8w25pr36l3x2kxls-solarus-1.6.0/include/solarus/core/MapData.h:21:0,
                 from /build/source/include/entities/entity_traits.h:21,
                 from /build/source/include/entities/entity_model.h:20,
                 from /build/source/include/entities/block.h:20,
                 from /build/source/src/entities/block.cpp:17:
/nix/store/jh9gbb71rbw6dbsl8w25pr36l3x2kxls-solarus-1.6.0/include/solarus/core/Size.h:22:10: fatal error: glm/vec2.hpp: No such file or directory
 #include <glm/vec2.hpp>
          ^~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/solarus-quest-editor.dir/build.make:388: CMakeFiles/solarus-quest-editor.dir/src/entities/block.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:73: CMakeFiles/solarus-quest-editor.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/g9lg9kllr22scl9sy0p5pnkbsxsv51di-solarus-quest-editor-1.6.0.drv' failed with exit code 2
error: build of '/nix/store/g9lg9kllr22scl9sy0p5pnkbsxsv51di-solarus-quest-editor-1.6.0.drv' failed
```
@samueldr Any ideas?
