From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox can't start due to missing libGL.so.1
Date: Sat, 12 Mar 2016 19:28:57 +0000
Message-ID: <13859.c195794785@nixpkgs.nixlore.dev>
In-Reply-To: <13859@nixpkgs.nixlore.dev>
References: <13859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13859#issuecomment-195794785
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas Unfortunately it doesn't, but it's for a different reason:
```
Traceback (most recent call last):
  File "dropbox/client/main.py", line 4698, in main_startup
  File "dropbox/client/main.py", line 2043, in run
  File "ui/common/uikit.py", line 401, in create_ui_kit
  File "dropbox/client/ui/qt/__init__.py", line 13, in <module>
  File "PyQt5/QtCore.py", line 14, in <module>
ImportError: /nix/store/rb22kxyp4jj8359ia2jrka92c2qdr61q-dropbox-3.14.7-bin/opt/dropbox/PyQt5.QtCore.so: undefined symbol: _ZNK11QMetaObject10Connection18isConnected_helperEv
```
Also from that same log, it printed out:
```
LD_LIBRARY_PATH: u'/nix/store/3piabk8nz65d46w5vagfygh7fxz0mpr3-dbus-libs-1.8.20/lib:/nix/store/f1p2lhaa5aj3g4ca9clvp43wyy7ymm6m-gcc-wrapper-4.9.3/lib:/nix/store/f2v2q0v7yx8w58lrkhxavp7qxc4qagrl-glib-2.44.1/lib:/nix/store/pn4q9wrbhs3j2fi36qp4gijfq8k0l6gg-libdrm-2.4.64/lib:/nix/store/siijhvj6aky6xln7115ijhnkfab37ra6-libffi-3.2.1/lib:/nix/store/1dijwd728zjnq2n1s81230m30cbbci3r-libICE-1.0.9/lib:/nix/store/xshvi3x91jcj4qgvacq8xmvdf7fnicvf-libSM-1.2.2/lib:/nix/store/cq2igqdkzx6nadsw9zy6807l5nn9zx9w-libX11-1.6.3/lib:/nix/store/720m8xjnl49yigx6zwc5fklbbw6ydy0b-libXmu-1.1.2/lib:/nix/store/0qbm6w87r0b01bzsa592g91nykwr41ax-ncurses-5.9/lib:/nix/store/gzybk8js1zi9d21jscc96vgm9gfsximd-popt-1.16/lib:/nix/store/gai2s0fq54m2idf2f53pn1yjnj6h5bk7-qtbase-5.5.0/lib:/nix/store/v4acq7mi9wfpk67y5fr6kwq2bwhyw7vw-qtdeclarative-5.5.0/lib:/nix/store/kx36rsf2f95qimbcpvvvvyra9ljv7fm5-qtwebkit-5.5.0/lib:/nix/store/v737f8si5ch9bccd05a5rjlf0jrr1k29-zlib-1.2.8/lib:/nix/store/y524saq63640d4rhlfq2mxqgnsvqd7fc-mesa-noglu-10.6.9/lib'
```
So at least I could check whether the lib path was good:
```
$ env LD_LIBRARY_PATH='(...)' ldd /nix/store/rb22kxyp4jj8359ia2jrka92c2qdr61q-dropbox-3.14.7-bin/opt/dropbox/PyQt5.QtWidgets.so | grep libGL
    libGL.so.1 => /nix/store/y524saq63640d4rhlfq2mxqgnsvqd7fc-mesa-noglu-10.6.9/lib/libGL.so.1 (0x00007fa08c155000)

```
Adding this lib path to the nixpkgs unstable binary manually does work:
```
env LD_LIBRARY_PATH='/nix/(...)-mesa-noglu-10.6.9/lib' /nix/(...)-dropbox-3.14.7/bin/dropbox
```
..so I'm pretty confident that your patch will fix my issue.
