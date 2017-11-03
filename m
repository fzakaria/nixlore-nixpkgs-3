From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Fri, 03 Nov 2017 16:47:11 +0000
Message-ID: <29558.c341761271@nixpkgs.nixlore.dev>
In-Reply-To: <29558@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#issuecomment-341761271
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I strange thing is that the error always refer to /tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh (drv-0) but the build happens in another directory  `note: keeping build directory ‘/tmp/nix-build-fcitx-4.2.9.4.drv-6’` so I wonder if this isn't some cmake deficiency somewhere .
```
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 26 bytes
-- Adding Fcitx Addon x11
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 111 bytes
env: '/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/cmake/fcitx-cmake-helper.sh': No such file or directory
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 479 bytes
CMake Error at cmake/FcitxMacro.cmake:637 (message):
  Cannot find a rule to convert
  /tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/src/module/x11/fcitx-x11.conf.in
  to
  /tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/build/src/module/x11/fcitx-x11.conf
Call Stack (most recent call first):
  cmake/FcitxMacro.cmake:474 (fcitx_translate_add_apply_source)
  cmake/FcitxMacro.cmake:368 (__fcitx_addon_config_file)
  src/module/x11/CMakeLists.txt:21 (fcitx_add_addon_full)


|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: read 231 bytes
-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-fcitx-4.2.9.4.drv-0/fcitx-4.2.9.4/build/CMakeFiles/CMakeError.log".
|   |   waiting for children
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: got EOF
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: woken up
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: build done
|   |   builder process for ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’ finished
|   |   killing all processes running under uid ‘30001’
|   |   note: keeping build directory ‘/tmp/nix-build-fcitx-4.2.9.4.drv-6’
|   |   builder for ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’ failed with exit code 1
|   |   lock released on ‘/nix/store/imb11jac62qyd72dpknfa65crz4widh1-fcitx-4.2.9.4.lock’
|   |   building of ‘/nix/store/7ja62in99ygisg4db32xas3ibmivllv9-fcitx-4.2.9.4.drv’: done

```
