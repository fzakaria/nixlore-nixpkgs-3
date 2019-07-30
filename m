From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura doesn't build if synctexSupport is set
Date: Tue, 30 Jul 2019 13:49:56 +0000
Message-ID: <65553.c516427195@nixpkgs.nixlore.dev>
In-Reply-To: <65553@nixpkgs.nixlore.dev>
References: <65553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65553#issuecomment-516427195
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think could be wrong? My sources are up to date:

```
$ git rev-parse HEAD
3e17fe45223a3734971c8da5a68e4dbe3ebc2c2e`
```

```
$ nix-build -A zathura
these derivations will be built:
  /nix/store/xhw65cjxj1my4xh1npzg539n1c26fzvv-zathura-core-0.4.3.drv
  /nix/store/40w50blmkjqaakybsij8qcxww8galvqb-zathura-pdf-mupdf-0.3.4.drv
  /nix/store/9ml2qcwh7lpnb4k4422kjkr1y23k9jmk-zathura-cb-0.1.8.drv
  /nix/store/dww281b32nfrfx7bvh6a52n4izm973dj-zathura-djvu-0.2.8.drv
  /nix/store/sjg8allnz21safggqq9pzz3v669vxyw4-zathura-ps-0.2.6.drv
  /nix/store/avcs1gyl5ymlbs0jhdjgfciww4x7j747-zathura-with-plugins-0.4.3.drv
building '/nix/store/xhw65cjxj1my4xh1npzg539n1c26fzvv-zathura-core-0.4.3.drv'...
unpacking sources
unpacking source archive /nix/store/n0h6ayib72i0n6rp23llh9d7yc45lwcn-zathura-0.4.3.tar.xz
source root is zathura-0.4.3
setting SOURCE_DATE_EPOCH to timestamp 1545492803 of file zathura-0.4.3/zathura/zathura.h
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/jln4hb15xwfb8gd58p4qdvih2jwyv4iv-zathura-core-0.4.3/lib --libexecdir=/nix/store/jln4hb15xwfb8gd58p4qdvih2jwyv4iv-zathura-core-0.4.3/libexec         --bindir=/nix/store/8i519ira8ql7crcpxfp18v49cqjvn01m-zathura-core-0.4.3-bin/bin --sbindir=/nix/store/8i519ira8ql7crcpxfp18v49cqjvn01m-zathura-core-0.4.3-bin/sbin         --includedir=/nix/store/vk36kjglxq979knf41dr6h0rknyrc1s2-zathura-core-0.4.3-dev/include         --mandir=/nix/store/smqfi6jw021yshbrwb5ipqgip5b88f62-zathura-core-0.4.3-man/share/man --infodir=/nix/store/8i519ira8ql7crcpxfp18v49cqjvn01m-zathura-core-0.4.3-bin/share/info         --localedir=/nix/store/jln4hb15xwfb8gd58p4qdvih2jwyv4iv-zathura-core-0.4.3/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/jln4hb15xwfb8gd58p4qdvih2jwyv4iv-zathura-core-0.4.3 -Dsqlite=enabled -Dmagic=enabled -Dmanpages=enabled -Dconvert-icon=enabled
The Meson build system
Version: 0.50.1
Source dir: /build/zathura-0.4.3
Build dir: /build/zathura-0.4.3/build
Build type: native build
Project name: zathura
Project version: 0.4.3
Native C compiler: /nix/store/hpzj855nkgjvg58nrhq4910sb9q3kss1-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Library m found: YES
Found pkg-config: /nix/store/01a3dppfi3rv03m8yx2nwxbkklggyzf9-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Dependency girara-gtk3 found: YES 0.3.2
Dependency glib-2.0 found: YES 2.60.4
Dependency gio-unix-2.0 found: YES 2.60.4
Dependency gthread-2.0 found: YES 2.60.4
Dependency gmodule-no-export-2.0 found: YES 2.60.4
Dependency gtk+-3.0 found: YES 3.24.10
Dependency cairo found: YES 1.16.0
Compiler for C supports arguments -Wall: YES
Compiler for C supports arguments -Wextra: YES
Compiler for C supports arguments -pedantic: YES
Compiler for C supports arguments -Werror=implicit-function-declaration: YES
Compiler for C supports arguments -Werror=vla: YES
Compiler for C supports arguments -fvisibility=hidden: YES
Dependency sqlite3 found: YES 3.28.0
Did not find CMake 'cmake'
Found CMake: NO
Dependency synctex found: NO (tried pkgconfig)

meson.build:72:0: ERROR: Dependency "synctex" not found, tried pkgconfig

A full log can be found at /build/zathura-0.4.3/build/meson-logs/meson-log.txt
builder for '/nix/store/xhw65cjxj1my4xh1npzg539n1c26fzvv-zathura-core-0.4.3.drv' failed with exit code 1
cannot build derivation '/nix/store/avcs1gyl5ymlbs0jhdjgfciww4x7j747-zathura-with-plugins-0.4.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/avcs1gyl5ymlbs0jhdjgfciww4x7j747-zathura-with-plugins-0.4.3.drv' failed
```
