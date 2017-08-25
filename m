From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing vimNox still brings in lots of X libraries
Date: Fri, 25 Aug 2017 15:08:43 +0000
Message-ID: <28566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28566
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

vimNox depends on a number of graphical/X libraries although the name suggests it shouldn't.

Cc: @lovek323 

### Steps to reproduce

```sh
[peter@host:~]$ nix-env -iA nixos.vimNox
installing ‘vim_configurable-8.0.0329’
these paths will be fetched (20.18 MiB download, 76.48 MiB unpacked):
  /nix/store/0bx873kv75h987kqpicq1jzfpmdn2l4c-libpciaccess-0.13.4
  /nix/store/0ljm46rfjnfwd3dzwqkabpjfc0m81nhx-libtiff-4.0.7
  /nix/store/1cvn95dn1x7alfx9an4gkzjl9kjjajwy-libXcursor-1.1.14
  /nix/store/28kl8a3kpwsyrq5kzz2326vkwsz29piw-lua-5.1.5
  /nix/store/3pajll3dbpiwxc2k6qh2y801hc6hqr9f-wayland-1.12.0
  /nix/store/51yk0fb2n0nbpjwphy2gmky6nwhz8f2m-libxshmfence-1.2
  /nix/store/6pmyhyc5x457x7f4nl629f9w5mndd5mn-libdaemon-0.14
  /nix/store/70vzqr4krl0cjmprrj4azqq0m7qnxfs8-libdrm-2.4.75
  /nix/store/7qk09rxjfccshx7q886gjq3a3dg8vj3g-jasper-2.0.12
  /nix/store/8hdzxlpi9mm7d7v5nc8ywp2z6sbbvhk7-libjpeg-turbo-1.5.1
  /nix/store/aj5xgmgllalaqby234pbdl0hraqkzs84-libXi-1.7.9
  /nix/store/bvlvwmwaayi2ciw7112ilc7d2izjg0z4-libXinerama-1.1.3
  /nix/store/c41d67q6bf2y7mhnly7pcmw44l61xjkg-avahi-0.6.32
  /nix/store/d2s6bjrm468gnn4mjfl0x0j56llfq6s4-libXrandr-1.5.1
  /nix/store/d9zr4s4ik7lg321lkgx28kqr4hhiz5p3-pixman-0.34.0
  /nix/store/gl2qh8lhh2jxjrmaxd2byb02siz5y3n3-libXcomposite-0.4.4
  /nix/store/h16x33fdw616273bkqx0k1jqhiw4864c-libpaper-1.1.24
  /nix/store/hb61xv7mir1zjl0x90rkih9mprp0xs7y-gtk+-2.24.31
  /nix/store/hn9k0wxx7c57adi43m1hx13k2bdv4zyk-graphite2-1.3.6
  /nix/store/hpk0yfk74h4axpl9cwfd16i6xxba25jz-vim_configurable-8.0.0329
  /nix/store/j6vz96i8cxxnhh6y9bc2y6i7hd0b6p19-libXfixes-5.0.2
  /nix/store/ka1gg08yl5xna95c336mxmcbd2cpjcyc-atk-2.22.0
  /nix/store/khrmc16rds7944s7c2rcbln1k3dl7q87-nixos-vimrc
  /nix/store/lgllzqjwq58w2gihnq8dkh6321iwd4gp-libXdamage-1.1.4
  /nix/store/m903k76y35q86jd3dzljfq5dssqda68f-cups-2.1.4
  /nix/store/p02x3hwvi35dhn8pyaqyyzp3k60jzb74-harfbuzz-1.4.2
  /nix/store/psacky1by1qmyxbjyb0m3268llgxlixg-libXxf86vm-1.1.4
  /nix/store/r96vs4wksj1wn1m2hpbvd7dm50cymgcy-mesa-noglu-17.0.2
  /nix/store/s1q2p3c7gjyihvymwcy7z26azglmvzfr-gdk-pixbuf-2.36.5
  /nix/store/w9isfi04krx3ak9g15gx8j61kjzfhwan-pango-1.40.3
  /nix/store/xb4hv2l6j3ivcjw782a1ymdi0rw9dhbb-libXft-2.3.2
  /nix/store/z7r4h3ghzl0mhv3hbaj91j80cpp7awpa-libXrender-0.9.10
  /nix/store/zsr0rclw0wfq07q38qhm9xncb57pca4q-cairo-1.14.8
  /nix/store/zzrq51zhfr2va7pvv69g2d4apnkrk29v-libusb-1.0.20
```

## Technical details

* System: NixOS 17.03
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.03.885.6024dd4067
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28566
