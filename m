From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update: neovim
Date: Sat, 23 May 2015 18:17:28 +0000
Message-ID: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates neovim to the nightly build from 2 days ago.

I created this patch based on 2d8cfe7 (which is my current channel-unstable commit) and tried to build it, but it failed because of:
```
In file included from /tmp/nix-build-neovim-nightly.drv-6/neovim-8c27b0d/src/nvim/terminal.c:43:0:
/nix/store/7i0azzx7mg2g3lygc433c7js89axbn8c-libvterm-0.99.7/include/vterm.h:29:18: fatal error: glib.h: No such file or directory
 #include <glib.h>
                  ^
compilation terminated.
src/nvim/CMakeFiles/nvim.dir/build.make:90: recipe for target 'src/nvim/auto/terminal.c.generated.h' failed
make[2]: *** [src/nvim/auto/terminal.c.generated.h] Error 1
CMakeFiles/Makefile2:110: recipe for target 'src/nvim/CMakeFiles/nvim.dir/all' failed
make[1]: *** [src/nvim/CMakeFiles/nvim.dir/all] Error 2
Makefile:113: recipe for target 'all' failed
make: *** [all] Error 2
note: keeping build directory ‘/tmp/nix-build-neovim-nightly.drv-6’
builder for ‘/nix/store/pfzg8m9pm1crwcbrw272d3cw9m935yk5-neovim-nightly.drv’ failed with exit code 2
```
libvterm fails to build, because it cannot find glib. Any ideas how to solve this issue?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7956
base-commit: f0311f9b8cd142a83ffcf738138fa51d0064e115
