From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No in-build execution for CMake managed builds
Date: Fri, 15 Jul 2022 00:04:54 +0000
Message-ID: <22060.c1185038226@nixpkgs.nixlore.dev>
In-Reply-To: <22060@nixpkgs.nixlore.dev>
References: <22060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22060#issuecomment-1185038226
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can someone add a section to @jtojnar's  https://github.com/jtojnar/cmake-snips on how to fix this without 
`"-DCMAKE_SKIP_BUILD_RPATH=ON"` workaround

https://github.com/NixOS/nixpkgs/pull/181243
https://github.com/NixOS/nixpkgs/pull/181540

the errors are
`    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/`
`    # file RPATH_CHANGE could not write new RPATH`

example of a error

https://hydra.nixos.org/build/183517097/log
https://github.com/SIPp/sipp/blob/f44d0cf5dec0013eff8fd7b4da885d455aa82e0e/CMakeLists.txt#L125

```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/wm6dndxvsnsxfv95dm3vgg7jm6b1vkzi-sipp-3.6.1/bin/sipp
CMake Error at cmake_install.cmake:55 (file):
  file RPATH_CHANGE could not write new RPATH:

    

  to the file:

    /nix/store/wm6dndxvsnsxfv95dm3vgg7jm6b1vkzi-sipp-3.6.1/bin/sipp

  The current RUNPATH is:

    /nix/store/wm6dndxvsnsxfv95dm3vgg7jm6b1vkzi-sipp-3.6.1/lib64:/nix/store/wm6dndxvsnsxfv95dm3vgg7jm6b1vkzi-sipp-3.6.1/lib:/nix/store/pkv4ngqc7arfqpr1bsn1bappvms9xbfg-ncurses-6.3-p20220507/lib:/nix/store/ff98lqrrlndgcai7hjrw50pjgdfmnixr-libpcap-1.10.1/lib:/nix/store/c8fc7saagp0vm5ll5mccpfnhg957pfya-openssl-1.1.1q/lib:/nix/store/x4h0a3mv3mw2sv3j2ysrl4wsacfrg7kq-lksctp-tools-1.0.17/lib:/nix/store/mhhlymrg2m70r8h94cwhv2d7a0c8l7g6-glibc-2.34-210/lib:/nix/store/xjmm9xg5sq47q63cbf447qalz9fmwp0v-gcc-11.3.0-lib/lib

  which does not contain:

    /var/empty/local/lib:

  as was expected.


make: *** [Makefile:100: install] Error 1

```
