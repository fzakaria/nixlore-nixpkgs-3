From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailutils-2.2 couldn't be built
Date: Mon, 11 Apr 2016 19:45:26 +0000
Message-ID: <14606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14606
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mailutils build fails on current master.
## output

```
nixos-rebuild switch -I nixpkgs=~/nixpkgs/
[...]
gcc -c -I. -Iproto -DHAVE_CONFIG_H -DFEAT_GUI_GTK  -I/nix/store/plmc39acnh2pjhyman32x2xax53q8q87-gtk+-2.24.29/include/gtk-2.0 -I/nix/store/plmc39acnh2pjhyman32x2xax53q8q87-gtk+-2.24.29/lib/gtk-2.0/include -I/nix/store/18brg8265mgnrzzll63n6rpzl4r89b1k-glib-2.46.2/include/glib-2.0 -I/nix/store/18brg8265mgnrzzll63n6rpzl4r89b1k-glib-2.46.2/lib/glib-2.0/include -I/nix/store/q0lzlcghx5i65h333sd0dzplmzmyxf3y-cairo-1.14.6/include/cairo -I/nix/store/62pnm2a9g72g6hd1z8v92czhjav4x25c-freetype-2.6.2/include/freetype2 -I/nix/store/62pnm2a9g72g6hd1z8v92czhjav4x25c-freetype-2.6.2/include -I/nix/store/62pnm2a9g72g6hd1z8v92czhjav4x25c-freetype-2.6.2/include/freetype2 -I/nix/store/q8lbgkz2c4f66nxylrqp4sq92094rmwp-fontconfig-2.11.1/include -I/nix/store/ypl7ms14w1qlmyxwfadyc6gdvf9wvmnp-expat-2.1.0/include -I/nix/store/62pnm2a9g72g6hd1z8v92czhjav4x25c-freetype-2.6.2/include/freetype2 -I/nix/store/wyc7dij7cavmn1ik1hhw0ma9qis88kkh-pango-1.38.1/include/pango-1.0 -I/nix/store/0kbdm8zygbqfgnkbsh1ngr7n26hfcs57-gdk-pixbuf-2.32.3/include/gdk-pixbuf-2.0 -I/nix/store/zxx7j2hmc4gwifchyvilid9n06d9bmya-atk-2.18.0/include/atk-1.0   -g -O2 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=1        -o objects/menu.o menu.c
  GEN    mu_logger.doc
  GEN    mu_port.doc
  GEN    mu_scm.doc
  GEN    mu_util.doc
  GEN    guile-procedures.texi
ERROR: unknown doc attribute: (cname (hash . hash) (id . scm_mu_address_get_personal) (hash . hash))
Makefile:1349: recipe for target 'guile-procedures.texi' failed
make[2]: *** [guile-procedures.texi] Error 1
make[2]: Leaving directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2/libmu_scm'
Makefile:1036: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-mailutils-2.2.drv-0/mailutils-2.2'
Makefile:909: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/11dpn01nnmmhlvac34xar1fz6vcxx0zl-mailutils-2.2.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/9sv3r188n1gz3r5b3fshhvbljkf9k1f2-system-path.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/26f8v3n2x2r5l771ra12cnmn53inz5py-unit-systemd-vconsole-setup.service’
building path(s) ‘/nix/store/ybvbg2yf9w2ib4yz39k86ghqrv47k502-vlock.pam’
cannot build derivation ‘/nix/store/kgnhjisyazxdg631h1y6j30mjisi556a-nixos-system-binary-16.09.git.a2aec04.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/kgnhjisyazxdg631h1y6j30mjisi556a-nixos-system-binary-16.09.git.a2aec04.drv’ failed
```
## Technical details
- System: NixOS 16.03pre76756.885acea (Emu) -> master on commit https://github.com/NixOS/nixpkgs/commit/a2aec04abcd0887f073355b7cb63641fa4b42a51
- Nix version: nix-env (Nix) 1.11.1
- Nixpkgs version: "16.03pre76756.885acea"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14606
