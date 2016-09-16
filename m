From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl: add support for llvm backend
Date: Fri, 16 Sep 2016 19:51:21 +0000
Message-ID: <18566.c247692697@nixpkgs.nixlore.dev>
In-Reply-To: <18566@nixpkgs.nixlore.dev>
References: <18566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18566#issuecomment-247692697
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build for me when I merge it into master:

```
gcc -c -I./ -I./src -I./src/vhdl -I./src/psl -I./src/vhdl/translate -I./src/ghdldrv -I./src/grt -I./src/ortho -I./src/ortho/llvm -I./src/ghdldrv -gnaty3befhkmr -gnatwa -gnatf -gnat05 -g -gnata -I- /tmp/nix-build-ghdl-llvm-0.33.drv-0/ghdl-v0.33-src/src/vhdl/xrefs.adb
gcc -c -I./ -I./src/grt -gnatec./src/grt/grt.adc -gnat05 -g -aI/nix/store/iikz79dh5mvpmh6w8gaxqzj41f9lxgww-gnat-4.5.4/lib/gcc/x86_64-unknown-linux-gnu/4.5.4/adainclude -aO/nix/store/iikz79dh5mvpmh6w8gaxqzj41f9lxgww-gnat-4.5.4/lib/gcc/x86_64-unknown-linux-gnu/4.5.4/adalib -I- /tmp/nix-build-ghdl-llvm-0.33.drv-0/ghdl-v0.33-src/src/grt/grt-vpi.adb
gcc -c -I./ -I./src -I./src/vhdl -I./src/psl -I./src/vhdl/translate -I./src/ghdldrv -I./src/grt -I./src/ortho -I./src/ortho/llvm -I./src/ghdldrv -gnaty3befhkmr -gnatwa -gnatf -gnat05 -g -gnata -I- /tmp/nix-build-ghdl-llvm-0.33.drv-0/ghdl-v0.33-src/src/vhdl/nodes_meta.adb
gcc -c -I./ -I./src/grt -gnatec./src/grt/grt.adc -gnat05 -g -aI/nix/store/iikz79dh5mvpmh6w8gaxqzj41f9lxgww-gnat-4.5.4/lib/gcc/x86_64-unknown-linux-gnu/4.5.4/adainclude -aO/nix/store/iikz79dh5mvpmh6w8gaxqzj41f9lxgww-gnat-4.5.4/lib/gcc/x86_64-unknown-linux-gnu/4.5.4/adalib -I- /tmp/nix-build-ghdl-llvm-0.33.drv-0/ghdl-v0.33-src/src/grt/grt-waves.adb
gnatmake: "nodes_meta.ali" incompatible ALI file, please recompile
gnatmake: "/tmp/nix-build-ghdl-llvm-0.33.drv-0/ghdl-v0.33-src/src/vhdl/nodes_meta.adb" compilation error
make[1]: *** [src/ortho/llvm/Makefile:11: ghdl1-llvm] Error 4
make[1]: Leaving directory '/tmp/nix-build-ghdl-llvm-0.33.drv-0/ghdl-v0.33-src'
```
