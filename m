From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?kicad_=E2=80=94_build_error?=
Date: Tue, 27 Feb 2018 09:10:43 +0000
Message-ID: <35836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35836
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to install kicad, it tries to build it and says:

In file included from /nix/store/rsbfjjd3xgs7i5ggb2rjy0j19ryvwxly-wxwidgets-3.0.3.1/include/wx-3.0/wx/strconv.h:17:0,
                 from /nix/store/rsbfjjd3xgs7i5ggb2rjy0j19ryvwxly-wxwidgets-3.0.3.1/include/wx-3.0/wx/strvararg.h:20,
                 from /nix/store/rsbfjjd3xgs7i5ggb2rjy0j19ryvwxly-wxwidgets-3.0.3.1/include/wx-3.0/wx/string.h:46,
                 from /nix/store/rsbfjjd3xgs7i5ggb2rjy0j19ryvwxly-wxwidgets-3.0.3.1/include/wx-3.0/wx/memory.h:15,
                 from /nix/store/rsbfjjd3xgs7i5ggb2rjy0j19ryvwxly-wxwidgets-3.0.3.1/include/wx-3.0/wx/object.h:19,
                 from /nix/store/rsbfjjd3xgs7i5ggb2rjy0j19ryvwxly-wxwidgets-3.0.3.1/include/wx-3.0/wx/wx.h:15,
                 from /tmp/nix-build-kicad-4.0.7.drv-0/kicad-4.0.7/include/fctsys.h:28,
                 from /tmp/nix-build-kicad-4.0.7.drv-0/kicad-4.0.7/eeschema/tool_sch.cpp:30:
/nix/store/rsbfjjd3xgs7i5ggb2rjy0j19ryvwxly-wxwidgets-3.0.3.1/include/wx-3.0/wx/buffer.h: In member function 'virtual void SCH_EDIT_FRAME::ReCreateVToolbar()':
/nix/store/rsbfjjd3xgs7i5ggb2rjy0j19ryvwxly-wxwidgets-3.0.3.1/include/wx-3.0/wx/buffer.h:127:9: internal compiler error: Segmentation fault
         DecRef();
         ^~~~~~
Please submit a full bug report,
with preprocessed source if appropriate.
See <http://gcc.gnu.org/bugs.html> for instructions.
make[2]: *** [eeschema/CMakeFiles/eeschema_kiface.dir/build.make:3486: eeschema/CMakeFiles/eeschema_kiface.dir/tool_sch.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:997: eeschema/CMakeFiles/eeschema_kiface.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for ‘/nix/store/i7syrigdh67fn81al0id3x02jdya3fj0-kicad-4.0.7.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/9bnv6c4lb0kkx861yj3d4zjccjc3j4jy-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2al26s56add0qvr73y6g0al92kshsb5x-nixos-system-ivanych-17.09.3047.8bce347f02f.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2al26s56add0qvr73y6g0al92kshsb5x-nixos-system-ivanych-17.09.3047.8bce347f02f.drv’ failed

Tried to build it several times and got approx the same but in different places.
Finally (after 3 builds by nixos-rebuild boot) — success.
Do not understand.

### Steps to reproduce

I install packages by putting it name in environment.systemPackages list.
I just tried to install kicad (by nixos-rebuild boot).

## Technical details
\# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.21, NixOS, 17.09.3047.8bce347f02f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3047.8bce347f02f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35836
