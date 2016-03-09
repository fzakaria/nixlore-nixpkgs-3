From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby.dev
Date: Wed, 09 Mar 2016 20:34:09 +0000
Message-ID: <13601.c194495088@nixpkgs.nixlore.dev>
In-Reply-To: <13601@nixpkgs.nixlore.dev>
References: <13601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13601#issuecomment-194495088
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running nox-review quite a bit on this and as a result have produced fixes that are now in master. There are still some failing tests but I think they are all unrelated to the proposed changes (see below).

A last issue is that the dev version gets "upgraded" to the regular version. Eg: ruby-2.3.0-dev -> ruby-2.3.0. Do you have any ideas on how to avoid that ?

```
# Xen issue https://github.com/NixOS/nixpkgs/issues/13590
 ‘/nix/store/1kbkvv6w44s60sh9p00dbskmk4amfnyh-libvirt-1.3.0.drv’
 ‘/nix/store/8480d54wfnlgkb5r0hrb5jgw5fnv6j6s-libvirt-glib-0.2.3.drv’
 ‘/nix/store/xifqihaygpqv500v10pfnshh45a047yy-libvirt-python-1.3.0.drv’
 ‘/nix/store/y5g0blijwzj9cvw5q649mpcjrfcck6xq-libvirt-python-1.3.0.drv’
 ‘/nix/store/vgqxpfy88pnmdg0rh6pyk241hx43l9bw-libguestfs-1.29.5.drv’
 ‘/nix/store/wviaqk1pmv7nbxn1yz912fad6yc7aci9-xen-4.5.2.drv’
 ‘/nix/store/3dmijq0nx5m8g7kapviwcmjvgrkbp47z-xen-4.5.0.drv’
 ‘/nix/store/psbsl8j4pckqljkm2lkm5yzdz7qzbh1b-xen-4.5.0.drv’
 ‘/nix/store/mb8ycmgnn5ar29cr7a82k60n1fnrkghs-virt-manager-1.3.1.drv’
 ‘/nix/store/zp14kjrav57nynzrgab8njcly0ixdhz0-virt-viewer-2.0.drv’ failed
 ‘/nix/store/4swcjkqijbx3cdlhwgy99b0r05hvg711-virtinst-0.600.4.drv’
 ‘/nix/store/6f6hidphi9pjkmcn7cpkaxzmprs9rnv5-collectd-5.5.0.drv’
 ‘/nix/store/nyv8yl69isbgqz9vmw708czh1wkwbx3p-gnome-boxes-3.18.1.drv’
 # Darwin only
 ‘/nix/store/7n86nlyc2x52m4yp3lg99mkcwffxjn9r-macvim-7.4.909.drv’
 # TODO: Really broken packaging, doesn't work with sandboxing
 ‘/nix/store/h54sk48d6g6zfrksci0dlv4qchhvccy6-openbr-0.5.drv’
 ‘/nix/store/f4bx84lmhhxfby1fvcbjm37lsl72dix2-openbr-0.5.drv’
 # Broken because of QT?
 ‘/nix/store/5f06p868qxgrsx0js112ljxb4j1ir3dr-antimony-0.8.0b.drv’
 # Luarocks compilation issue. module 'std.debug_init' not found:
 ‘/nix/store/7b72p2alrvchk3ajdphfgq24wfx93mxz-mudlet-3.0.0-delta.drv’
 # qt cmath 32:5: note:   'std::isnan'
 ‘/nix/store/97dn2i782nscksm45970i60c40v52rrh-mgba-0.3.1.drv’
 # scripts/cl_gobject.c:488:5: error: non-floating-point argument in call to function `'__builtin_isnan'`
 ‘/nix/store/55wik09nmyg1j65c23g8cjix8lw6dkps-dwb-2015-07-07.drv’
 ‘/nix/store/cxy620918cihsrm6g6700kf6iizwpv8x-dwb-2015-07-07.drv’
 # Project ERROR: Unknown module(s) in QT: qml quick webkitwidgets x11extras
 ‘/nix/store/kwyki5b76iwxpjc2h9gmkmf17xcww0md-shotcut-14.09.drv’
 # source is broken / down
 ‘/nix/store/dknff5gshprnabk1hqy7jh60vmkhnkjf-rq-3.4.0.drv’
 # /usr/bin/env sandbox issue
 ‘/nix/store/cvm7d5rs00l84bsdbngr1dic4vqi3g97-sage-6.8.drv’
 # cp: missing destination file operand after '/nix/store/c0hsw6dyzx23dl4bfyby2lw85vs431rf-lp_solve-5.5.2.0/lib'
 ‘/nix/store/g0z6ic4mdc27zqjqiq4rvjn5wlk5fz2b-openmodelica.drv’
 # gcc: error: /tmp/nix-build-jsaddle-0.3.0.1.drv-0/ghc7223_0/ghc_31.o: No such file or directory
 ‘/nix/store/qpgw3sqiqmq6rvipx9pw3ia2axbjdprl-leksah.drv’
 # ? seems to work
 ‘/nix/store/85avf6an77lck8fpi65qgm1cpzrpdmf4-vlc-2.2.2.drv’
 ‘/nix/store/v0ifkhy05fbzpiwss8q234ws2986d37n-signon-8.57.drv’
 # TODO: not directly reachable
 ‘/nix/store/486mqnyqhpzmsfrpcfdd89xcrwnxpz5f-phonon-backend-vlc-0.8.2.drv’
 ‘/nix/store/am2zhavbk7fjqlc30hw3vwvkgikcmap9-calamares-1.0.drv’
 ‘/nix/store/g66rfa9jcighcaq5vpdypdwryn4c76b8-xapian-bindings-1.2.8.drv’
 ‘/nix/store/vq8aalvg11mh5jw7makas6dj6f20yxjr-xapian-bindings-1.0.23.drv’
 ‘/nix/store/s2swpa6r6xdr3h46ngvx6bs34marnh48-perl-Sys-Virt-1.2.19.drv’
 ‘/nix/store/y9m34gfi6mdv80shvk0sgw3ss8dg5r5i-kde-l10n-sr-qt5-15.12.1.drv’
```
