From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 18 Jan 2019 15:20:40 +0000
Message-ID: <48637.c455581790@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-455581790
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@davidak Mind testing this soon once I make those changes?

@worldofpeace sure, just ping me when it's ready.

Right now i wanted to test if issue 4. is also fixed on my setup and if the rest still works, but build fails.

```
...
checking whether gcc is Clang... no
checking for pkg-config... no
checking for GLIB - version >= 2.8.0... no
*** A new enough version of pkg-config was not found.
*** See http://www.freedesktop.org/software/pkgconfig/
configure: error: gobject is required to build pygtk?
patching script interpreter paths in ./libquadmath/configure
./libquadmath/configure: interpreter directive changed from " /bin/sh" to "/nix/store/bb8vnqjnacib02kxr2jdnsya4s960irq-bootstrap-tools/bin/sh"
builder for '/nix/store/w6gxkrsvyr270gxlvap8dwrh8cmmc29z-python2.7-pygtk-2.24.0.drv' failed with exit code 1
cannot build derivation '/nix/store/ljbcljlbwc3w8vmvqmy3zpzpnsasrcch-libappindicator-gtk2-12.10.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xk1m6wfjgnskr91f2f5m4xfk7z25p4dn-libappindicator-gtk3-12.10.0.drv': 1 dependencies couldn't be built
building '/nix/store/n7jn82pwqi1cy5rmziknhm0q191bp9ws-python3.7-PyYAML-3.13.drv'...
cannot build derivation '/nix/store/pdcdnis9ym2ls0rgdb7k6yhsd4n16vrx-spice-gtk-0.35.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4g7rkvlzh60rb4nri7wrm4lmpw8lx3v8-appimage-run-usr-target.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m32lv7b6lgsihnpyjfz2014g2ppskx7n-network-manager-applet-1.8.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vw15ykhabcwpnxlw7kliflsi7w3ivny9-network-manager-applet-1.8.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xgbg9byhp8i28m559cfj20152xqq4r87-remmina-1.2.32.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lb0wn1mir2falnpzcb58xh1yjnl8zfbx-NetworkManager-fortisslvpn-gnome-1.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/78188flagx380vn5dah6s67f84fl1vfz-NetworkManager-iodine-gnome-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9rrzvrplx4dblm81bwkdanly37mq9mvi-NetworkManager-l2tp-gnome-1.2.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rprknyh3ax5hhv3j621lyya0n3dhlcg7-NetworkManager-openvpn-gnome-1.8.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hqs24kxx5hjr628dxfx53s0nnrgaq3pb-NetworkManager-strongswan-1.4.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/amfjv82lvrfs4vll09c0xk0z9hdx66jr-NetworkManager-vpnc-gnome-1.2.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7sna9qxsz3rm7izgcv4hpg4sllkxgq40-gnome-shell-3.30.2.drv': 1 dependencies couldn't be built
building '/nix/store/8gdjimsnjlf13nz2khd4zfby3vvd7dcr-python3.7-evdev-1.1.2.drv'...
building '/nix/store/daj8ygmgih825wlywkfqgr15iwr9nxcg-python3.7-olefile-0.46.drv'...
building '/nix/store/cvv93xvdgcr01zczd0l6ddyqcc5v2162-python3.7-pycairo-1.18.0.drv'...
building '/nix/store/22llgbmyr5k7vpmxqkgph4w19v3w7gjc-python3.7-pygobject-2.28.6.drv'...
building '/nix/store/0yrh6brwl5p1zgkbn7ap7n1s77d60932-python3.7-python-setproctitle-1.1.9.drv'...
building '/nix/store/wrayciscr97iskrfllipldxkymiz8pnx-python3.7-pyxdg-0.26.drv'...
building '/nix/store/fifjarr4qa1jkazzxq6nfq0841lkwkcm-qemu-host-cpu-only-3.1.0.drv'...
building '/nix/store/5yxis0fbzk4mb1qyw8mrwvmdzr8wkr94-qemu.conf.drv'...
cannot build derivation '/nix/store/y96pch0ca167p7w87dyzz9220dfxaifb-switchboard-plug-network-2.1.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n0f0kn1pa5zi2p95czx3gvgv0mmwisis-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8lb4m4y0apnz6fdh5vssds41wfhwb7nc-wingpanel-indicator-network-2.2.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sp3f98bljbf3rln3mdz83cchyw0j5xlf-nixos-system-imac-19.03.git.ff43773.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sp3f98bljbf3rln3mdz83cchyw0j5xlf-nixos-system-imac-19.03.git.ff43773.drv' failed

```
