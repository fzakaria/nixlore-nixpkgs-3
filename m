From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: drop unused onlyLibVLC argument
Date: Mon, 16 Apr 2018 23:56:45 +0000
Message-ID: <39021.c381786172@nixpkgs.nixlore.dev>
In-Reply-To: <39021@nixpkgs.nixlore.dev>
References: <39021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39021#issuecomment-381786172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39021&attempt_id=4d341ce3-a414-41cf-84a0-735b11a3db49)

Attempted: vlc

Partial log (click to expand)
```
libtool: install: /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c .libs/libvdpau_deinterlace_plugin.soT /nix/store/s2g5fybr8bcwfqm6py9s70fp0rxdqj4c-vlc-2.2.8/lib/vlc/plugins/vdpau/libvdpau_deinterlace_plugin.so
libtool: install: /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c .libs/libvdpau_deinterlace_plugin.lai /nix/store/s2g5fybr8bcwfqm6py9s70fp0rxdqj4c-vlc-2.2.8/lib/vlc/plugins/vdpau/libvdpau_deinterlace_plugin.la
libtool: install: warning: relinking `libvdpau_adjust_plugin.la'
libtool: install: (cd /build/vlc-2.2.8/modules/hw/vdpau; /nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash /build/vlc-2.2.8/modules/hw/vdpau/../../../libtool  --silent --tag CC --mode=relink gcc -I/nix/store/wn2vdrc49kk44jhplgidljwwd8ndfi9s-libvdpau-1.1.1-dev/include -g -O2 -Wall -Wextra -Wsign-compare -Wundef -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Wmissing-prototypes -Wvolatile-register-var -Werror-implicit-function-declaration -pipe -fvisibility=hidden -O4 -fno-math-errno -funsafe-math-optimizations -fno-rounding-math -fno-signaling-nans -fcx-limited-range -funroll-loops -fomit-frame-pointer -avoid-version -module -export-symbols-regex "^vlc_entry" -shrext .so -no-undefined ../../../compat/libcompat.la ../../../src/libvlccore.la -o libvdpau_adjust_plugin.la -rpath /nix/store/s2g5fybr8bcwfqm6py9s70fp0rxdqj4c-vlc-2.2.8/lib/vlc/plugins/vdpau libvdpau_adjust_plugin_la-adjust.lo libvdpau_adjust_plugin_la-picture.lo libvlc_vdpau.la )
libtool: install: /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c .libs/libvdpau_adjust_plugin.soT /nix/store/s2g5fybr8bcwfqm6py9s70fp0rxdqj4c-vlc-2.2.8/lib/vlc/plugins/vdpau/libvdpau_adjust_plugin.so
libtool: install: /nix/store/0svz5all13h1lxkfbx5y9vvy6r4cy422-coreutils-8.29/bin/install -c .libs/libvdpau_adjust_plugin.lai /nix/store/s2g5fybr8bcwfqm6py9s70fp0rxdqj4c-vlc-2.2.8/lib/vlc/plugins/vdpau/libvdpau_adjust_plugin.la
libtool: install: warning: relinking `libvdpau_sharpen_plugin.la'
libtool: install: (cd /build/vlc-2.2.8/modules/hw/vdpau; /nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash /build/vlc-2.2.8/modules/hw/vdpau/../../../libtool  --silent --tag CC --mode=relink gcc -I/nix/store/wn2vdrc49kk44jhplgidljwwd8ndfi9s-libvdpau-1.1.1-dev/include -g -O2 -Wall -Wextra -Wsign-compare -Wundef -Wpointer-arith -Wbad-function-cast -Wwrite-strings -Wmissing-prototypes -Wvolatile-register-var -Werror-implicit-function-declaration -pipe -fvisibility=hidden -O4 -fno-math-errno -funsafe-math-optimizations -fno-rounding-math -fno-signaling-nans -fcx-limited-range -funroll-loops -fomit-frame-pointer -avoid-version -module -export-symbols-regex "^vlc_entry" -shrext .so -no-undefined ../../../compat/libcompat.la ../../../src/libvlccore.la -o libvdpau_sharpen_plugin.la -rpath /nix/store/s2g5fybr8bcwfqm6py9s70fp0rxdqj4c-vlc-2.2.8/lib/vlc/plugins/vdpau libvdpau_sharpen_plugin_la-sharpen.lo libvdpau_sharpen_plugin_la-picture.lo libvlc_vdpau.la )
building of '/nix/store/rfs4lcl3k2s5ik8jnszy6mg1sb2ifvr8-vlc-2.2.8.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/rfs4lcl3k2s5ik8jnszy6mg1sb2ifvr8-vlc-2.2.8.drv' failed
```
