From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.8 segfaults when importing cgo
Date: Tue, 14 Mar 2017 21:58:16 +0000
Message-ID: <23900.c286574136@nixpkgs.nixlore.dev>
In-Reply-To: <23900@nixpkgs.nixlore.dev>
References: <23900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23900#issuecomment-286574136
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work for me, and my `go` has the same store path as yours:

```
[nix-shell:~/nixpkgs]$ git rev-parse HEAD
fe339d281bd1947983a8d590736227707a9f56b9

[nix-shell:~/nixpkgs]$ NIX_DEBUG=1 go build main.go
warning: GOPATH set to GOROOT (/nix/store/4lvfb1rwpf2cfyx3rf6ki8j0rkiqk5jm-go-1.8/share/go) has no effect
# command-line-arguments
original flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -I
  .
  -fPIC
  -m64
  -pthread
  -fmessage-length=0
  -fdebug-prefix-map=/run/user/1000/go-build342450023=/tmp/go-build
  -gno-record-gcc-switches
  -I
  $WORK/command-line-arguments/_obj/
  -g
  -O2
  -o
  $WORK/command-line-arguments/_obj/_cgo_export.o
  -c
  $WORK/command-line-arguments/_obj/_cgo_export.c
extraBefore flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
extraAfter flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -B/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -B/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/
  -idirafter
  /nix/store/zj5k6nandjij75093g2q3f2191hvf1xi-glibc-2.23-dev/include
  -idirafter
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/include-fixed
  -B/nix/store/6rfvkcxwglqxq08kh7w8a08p533m39gj-gcc-wrapper-5.3.0/bin/
# command-line-arguments
original flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -I
  .
  -fPIC
  -m64
  -pthread
  -fmessage-length=0
  -fdebug-prefix-map=/run/user/1000/go-build342450023=/tmp/go-build
  -gno-record-gcc-switches
  -I
  $WORK/command-line-arguments/_obj/
  -g
  -O2
  -o
  $WORK/command-line-arguments/_obj/main.cgo2.o
  -c
  $WORK/command-line-arguments/_obj/main.cgo2.c
extraBefore flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
extraAfter flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -B/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -B/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/
  -idirafter
  /nix/store/zj5k6nandjij75093g2q3f2191hvf1xi-glibc-2.23-dev/include
  -idirafter
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/include-fixed
  -B/nix/store/6rfvkcxwglqxq08kh7w8a08p533m39gj-gcc-wrapper-5.3.0/bin/
# command-line-arguments
original flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -I
  .
  -fPIC
  -m64
  -pthread
  -fmessage-length=0
  -fdebug-prefix-map=/run/user/1000/go-build342450023=/tmp/go-build
  -gno-record-gcc-switches
  -I
  $WORK/command-line-arguments/_obj/
  -g
  -O2
  -o
  $WORK/command-line-arguments/_obj/_cgo_main.o
  -c
  $WORK/command-line-arguments/_obj/_cgo_main.c
extraBefore flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
extraAfter flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -B/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -B/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/
  -idirafter
  /nix/store/zj5k6nandjij75093g2q3f2191hvf1xi-glibc-2.23-dev/include
  -idirafter
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/include-fixed
  -B/nix/store/6rfvkcxwglqxq08kh7w8a08p533m39gj-gcc-wrapper-5.3.0/bin/
# command-line-arguments
original flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -I
  .
  -fPIC
  -m64
  -pthread
  -fmessage-length=0
  -fdebug-prefix-map=/run/user/1000/go-build342450023=/tmp/go-build
  -gno-record-gcc-switches
  -o
  $WORK/command-line-arguments/_obj/_cgo_.o
  $WORK/command-line-arguments/_obj/_cgo_main.o
  $WORK/command-line-arguments/_obj/_cgo_export.o
  $WORK/command-line-arguments/_obj/main.cgo2.o
  -g
  -O2
extraBefore flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -Wl,-dynamic-linker
  -Wl,/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/ld-linux-x86-64.so.2
extraAfter flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -B/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -B/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/
  -idirafter
  /nix/store/zj5k6nandjij75093g2q3f2191hvf1xi-glibc-2.23-dev/include
  -idirafter
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/include-fixed
  -B/nix/store/6rfvkcxwglqxq08kh7w8a08p533m39gj-gcc-wrapper-5.3.0/bin/
  -Wl,-rpath
  -Wl,/nix/store/qaw397in4ax36wwwzzn9x468bg29mfkg-shell/lib64
  -Wl,-rpath
  -Wl,/nix/store/qaw397in4ax36wwwzzn9x468bg29mfkg-shell/lib
  -L/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib
  -L/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
original flags to /nix/store/l7bxj0v0wb4mg8fkjb00mdh7ggyw5wfw-binutils-2.26/bin/ld:
  -plugin
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/libexec/gcc/x86_64-unknown-linux-gnu/5.3.0/liblto_plugin.so
  -plugin-opt=/nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/libexec/gcc/x86_64-unknown-linux-gnu/5.3.0/lto-wrapper
  -plugin-opt=-fresolution=/run/user/1000/cc9cDcEH.res
  -plugin-opt=-pass-through=-lgcc
  -plugin-opt=-pass-through=-lgcc_s
  -plugin-opt=-pass-through=-lpthread
  -plugin-opt=-pass-through=-lc
  -plugin-opt=-pass-through=-lgcc
  -plugin-opt=-pass-through=-lgcc_s
  --eh-frame-hdr
  -m
  elf_x86_64
  -dynamic-linker
  /nix/store/zj5k6nandjij75093g2q3f2191hvf1xi-glibc-2.23-dev/lib64/ld-linux-x86-64.so.2
  -o
  $WORK/command-line-arguments/_obj/_cgo_.o
  /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/crt1.o
  /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/crti.o
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/crtbegin.o
  -L/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib
  -L/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -L/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -L/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib
  -L/nix/store/6rfvkcxwglqxq08kh7w8a08p533m39gj-gcc-wrapper-5.3.0/bin
  -L/nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0
  -L/nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/../../../../lib64
  -L/nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/../../..
  -dynamic-linker
  /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/ld-linux-x86-64.so.2
  $WORK/command-line-arguments/_obj/_cgo_main.o
  $WORK/command-line-arguments/_obj/_cgo_export.o
  $WORK/command-line-arguments/_obj/main.cgo2.o
  -rpath
  /nix/store/qaw397in4ax36wwwzzn9x468bg29mfkg-shell/lib64
  -rpath
  /nix/store/qaw397in4ax36wwwzzn9x468bg29mfkg-shell/lib
  -lgcc
  --as-needed
  -lgcc_s
  --no-as-needed
  -lpthread
  -lc
  -lgcc
  --as-needed
  -lgcc_s
  --no-as-needed
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/crtend.o
  /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/crtn.o
extra flags to /nix/store/l7bxj0v0wb4mg8fkjb00mdh7ggyw5wfw-binutils-2.26/bin/ld:
  -rpath
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/libexec/gcc/x86_64-unknown-linux-gnu/5.3.0
  -rpath
  /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib
  -rpath
  /nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
# command-line-arguments
original flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -I
  .
  -fPIC
  -m64
  -pthread
  -fmessage-length=0
  -fdebug-prefix-map=/run/user/1000/go-build342450023=/tmp/go-build
  -gno-record-gcc-switches
  -o
  $WORK/command-line-arguments/_obj/_all.o
  $WORK/command-line-arguments/_obj/_cgo_export.o
  $WORK/command-line-arguments/_obj/main.cgo2.o
  -g
  -O2
  -Wl,-r
  -nostdlib
  -Wl,--build-id=none
extraBefore flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -Wl,-dynamic-linker
  -Wl,/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/ld-linux-x86-64.so.2
extraAfter flags to /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/bin/gcc:
  -B/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -B/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/
  -idirafter
  /nix/store/zj5k6nandjij75093g2q3f2191hvf1xi-glibc-2.23-dev/include
  -idirafter
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/include-fixed
  -B/nix/store/6rfvkcxwglqxq08kh7w8a08p533m39gj-gcc-wrapper-5.3.0/bin/
  -Wl,-rpath
  -Wl,/nix/store/qaw397in4ax36wwwzzn9x468bg29mfkg-shell/lib64
  -Wl,-rpath
  -Wl,/nix/store/qaw397in4ax36wwwzzn9x468bg29mfkg-shell/lib
  -L/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib
  -L/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
original flags to /nix/store/l7bxj0v0wb4mg8fkjb00mdh7ggyw5wfw-binutils-2.26/bin/ld:
  -plugin
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/libexec/gcc/x86_64-unknown-linux-gnu/5.3.0/liblto_plugin.so
  -plugin-opt=/nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/libexec/gcc/x86_64-unknown-linux-gnu/5.3.0/lto-wrapper
  -plugin-opt=-fresolution=/run/user/1000/cctXUK6I.res
  --eh-frame-hdr
  -m
  elf_x86_64
  -dynamic-linker
  /nix/store/zj5k6nandjij75093g2q3f2191hvf1xi-glibc-2.23-dev/lib64/ld-linux-x86-64.so.2
  -o
  $WORK/command-line-arguments/_obj/_all.o
  -L/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib
  -L/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -L/nix/store/kwnxqfbaas7x250ll7rar137ialia58j-gcc-5.3.0-lib/lib
  -L/nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib
  -L/nix/store/6rfvkcxwglqxq08kh7w8a08p533m39gj-gcc-wrapper-5.3.0/bin
  -L/nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0
  -L/nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/../../../../lib64
  -L/nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/lib/gcc/x86_64-unknown-linux-gnu/5.3.0/../../..
  -dynamic-linker
  /nix/store/9xsjqbsldr86vvs7p5ps4qlkjv9dhc0k-glibc-2.23/lib/ld-linux-x86-64.so.2
  $WORK/command-line-arguments/_obj/_cgo_export.o
  $WORK/command-line-arguments/_obj/main.cgo2.o
  -r
  --build-id=none
  -rpath
  /nix/store/qaw397in4ax36wwwzzn9x468bg29mfkg-shell/lib64
  -rpath
  /nix/store/qaw397in4ax36wwwzzn9x468bg29mfkg-shell/lib
extra flags to /nix/store/l7bxj0v0wb4mg8fkjb00mdh7ggyw5wfw-binutils-2.26/bin/ld:
  -rpath
  /nix/store/qgyh9g71h2afgkyhz3b4zbxknw7han7r-gcc-5.3.0/libexec/gcc/x86_64-unknown-linux-gnu/5.3.0

[nix-shell:~/nixpkgs]$ ./main

[nix-shell:~/nixpkgs]$ 
```
