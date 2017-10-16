From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput update
Date: Mon, 16 Oct 2017 03:40:01 +0000
Message-ID: <29784.c336772643@nixpkgs.nixlore.dev>
In-Reply-To: <29784@nixpkgs.nixlore.dev>
References: <29784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29784#issuecomment-336772643
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I encountered an error when building some packages on master, and it seems this package does not build on my machine, probably caused by this package update?
```
$ git rev-parse HEAD
7bf191337ef46e5ca5f5860419c8a85c446a5a45

$ nix-build -K -A libinput
these derivations will be built:
  /nix/store/4dpjnpig1f8pqv7xf2vz4ahj7ir68q8v-libinput-1.8.3.drv
building path(s) ‘/nix/store/01nvilz1bdpp769s6fbrg8q01awbf8l0-libinput-1.8.3’, ‘/nix/store/kk567v10lil4x29pvcwy715phcaxdhjq-libinput-1.8.3-dev’
unpacking sources
unpacking source archive /nix/store/prq85hx8633889hsmj3229l82dhxawl9-libinput-1.8.3.tar.xz
source root is libinput-1.8.3
setting SOURCE_DATE_EPOCH to timestamp 1507087887 of file libinput-1.8.3/tools/libinput.1
patching sources
applying patch /nix/store/h7wgnsji81gcdbgr15by4q4p3v9kc7d5-udev-absolute-path.patch
patching file meson.build
configuring
meson flags: --buildtype=release --prefix=/nix/store/01nvilz1bdpp769s6fbrg8q01awbf8l0-libinput-1.8.3 -Ddocumentation=false -Ddebug-gui=false -Dtests=false 
Warning: You are using 'ANSI_X3.4-1968' which is not a Unicode-compatible locale.
You might see errors if you use UTF-8 strings as filenames, as strings, or as file contents.
Please switch to a UTF-8 locale for your platform.
The Meson build system
Version: 0.43.0
Source dir: /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3
Build dir: /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3/build
Build type: native build

Meson encountered an error in file meson_options.txt, line 1, column 0:
Invalid kwargs for option "udev-dir": "default"

A full log can be found at /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3/build/meson-logs/meson-log.txt
note: keeping build directory ‘/tmp/nix-build-libinput-1.8.3.drv-0’
builder for ‘/nix/store/4dpjnpig1f8pqv7xf2vz4ahj7ir68q8v-libinput-1.8.3.drv’ failed with exit code 1
error: build of ‘/nix/store/4dpjnpig1f8pqv7xf2vz4ahj7ir68q8v-libinput-1.8.3.drv’ failed

$ cat /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3/build/meson-logs/meson-log.txt
Build started at 2017-10-16T03:37:28.968437
Python binary: /nix/store/2lb6nn8ivk1alhckv43n7734lqwbw7h9-python3-3.6.2/bin/python3.6m
Python system: Linux
The Meson build system
Version: 0.43.0
Source dir: /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3
Build dir: /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3/build
Build type: native build

```
