From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Fri, 10 Nov 2017 22:56:21 +0000
Message-ID: <31094.c343608770@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-343608770
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've integrated your patch, thanks.

Without `stdenv.lib.closePropagation` in `pkgs/development/interpreters/python/wrapper.nix`, `ibus-setup` and `python3.withPackages` seem to work, and closure has significantly less `dev` paths in it (21 before this change and 4 after, see previous closures in https://github.com/NixOS/nixpkgs/pull/31458#issuecomment-343561174):

```
$ nix-build ~/Projects/nixpkgs/ -A ibus
/nix/store/qlkr56zahbxny5f6y8aqb11420p3k3gi-ibus-1.5.17
$ nix-store --query --requisites result
/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75
/nix/store/cqjq489nydhz27rjlrhcxx9bizwxr56j-attr-2.4.47
/nix/store/szf0cpzndm3ic2vh344sr024r19jdxx1-acl-2.2.52
/nix/store/0abay33zgwqgchdzzq6h88ac4963smwf-coreutils-8.28
/nix/store/43h1b33sickcv3d4gsm0ypsngza06x5l-pcre-8.41
/nix/store/nb8114h6xhkcf0l8jc42hr5fcqay908g-libffi-3.2.1
/nix/store/qz2lprii3jxy0wybggj4h3304ij7m56p-zlib-1.2.11
/nix/store/vly150v5s6l5y4pvh8lw2z09wq4syj1s-util-linux-2.31
/nix/store/0cgwsihhxi6vzix5vdchrvj8m4qzb3r1-glib-2.54.1
/nix/store/4ada72n7785wwazv42fhsnxjvilaa3aj-bash-4.4-p12
/nix/store/wfq4zjwgbjbxny0nv56ys3mc7i30x6ic-libIDL-0.8.14
/nix/store/0g71q1rgxmmv7bp44vyrrqn63prmasgd-ORBit2-2.14.19
/nix/store/ni3s4gas1c95aqkkr67pla6k66chkmb8-gcc-6.4.0-lib
/nix/store/dklc25dla8b5am9ywci4g4wmilzk50fc-gmp-6.1.2
/nix/store/4yv573zc7mv1m62yw84003r78d8swjaw-nettle-3.3
/nix/store/mlmwnxqd5p75lnwdmnw6i5vrh4fhfh2p-openssl-1.0.2m
/nix/store/hwb551a48jchz8kv3nxh629bk0pj8smk-libevent-2.1.8
/nix/store/jrasy4ivdfs0z117wra3l3ylwgkc5aaz-expat-2.2.5
/nix/store/0p4mn2xw4ahz1h7qsm20kfr1yc3jg92h-unbound-1.6.7-lib
/nix/store/5fcpyi3vlxbgllb4dnxrqydyfy2f7s8v-gdbm-1.13
/nix/store/az10kjba9f71m2kr39wcgqyv9klz347w-xz-5.2.3
/nix/store/gn56m9xpwk33xxrp8xrj2jr6d57jspic-ncurses-6.0-20170902
/nix/store/vbcyvh7rlbmpp85pssmcx4r8nn883dqa-bzip2-1.0.6.0.1
/nix/store/z90s4radpf90mdmmaw9ld33rs371rdgf-sqlite-3.21.0
/nix/store/zmjhihhfb9kxmb55zr3qw949mljfy2l1-readline-6.3p08
/nix/store/166s7l3yjqfc8dj5hfqjb09dbfvp1850-python3-3.6.3
/nix/store/1bkj4si57gq4hc9dmjkg5x41df04y3s2-python-recursive-pth-loader-1.0
/nix/store/1br4sydl06f16hwii9ryxxjqisw613lv-iso-codes-3.74
/nix/store/imyghld283zy7gkl0nc7kiabwv8s85c9-libICE-1.0.9
/nix/store/1gawvhhwpri8mdxjpfk5k24l39rbb2k7-libSM-1.2.2
/nix/store/1hmqll2jczwx0sksbd42qr08kvv8ys9g-zlib-1.2.11-dev
/nix/store/a83mwdh3xla231kjk1w475awzyk1yhfq-libpng-apng-1.6.34
/nix/store/hwqqym5ghdzfdzpc3g0za5w4m9pqnvs9-libjpeg-turbo-1.5.2
/nix/store/5gbphnrkqvm1rcffpy30ngpqx7fr7lml-libtiff-4.0.8
/nix/store/q87ni9psb36rh7as0xmw8r4i5sabg2iy-libXdmcp-1.1.2
/nix/store/x406s840qhnrckrphzqnzmkjacwqdinr-libXau-1.0.8
/nix/store/vmqni292w8yb9ds6bcadq7ym1n06pixs-libxcb-1.12
/nix/store/7kk1999bpav8lp097g671dxpjzcaxfqw-libX11-1.6.5
/nix/store/7wcyb7x9ll14xgb8h8s97zcd78j2j8ss-jasper-2.0.13
/nix/store/nmhcfv29nxng0hrdfag784n1zf60pmz3-gdk-pixbuf-2.36.7
/nix/store/1rq5xis1yg3ffqmggbmyg6mxk24r6yac-libnotify-0.7.7
/nix/store/4d2yvmg5mdxvn8lrlq7ifnkba7b0zx0n-libgpg-error-1.27
/nix/store/8q6k0cmwv81xz3gdfwyhj94k5fv8vs0h-libcap-2.25-lib
/nix/store/nrq4f4r3fljbsw7ky2ad52sbn18kjvxw-libgcrypt-1.8.1
/nix/store/r7ygpshlmfhjx9phh6h9qahj5zsykx6y-lz4-131
/nix/store/mdb9cz4hz554qqd6hvzsjv53awzgpqkj-systemd-234-lib
/nix/store/1zcqwpjfy78w1xaq799idxp4d36j0zm2-dbus-1.10.24-lib
/nix/store/410gjj0q962wbwy0ynchgx6ds1kwp1cv-libXfixes-5.0.2
/nix/store/4lgamb95j4jnlqiwxyf6nvhrx8r9vqkx-json-glib-1.4.2
/nix/store/56gzb238f6xgcr0i6rf8lyqb1ns4wml9-cracklib-2.9.6
/nix/store/5abak7azq3inwwvss2ldkpxxs9rh6r5v-libtasn1-4.12
/nix/store/56qlrnhpkr1qgg5gascvdvlskdpia82z-p11-kit-0.23.7
/nix/store/7vqbmwjv8acb3afqvd9bip13xh6f12ps-glibc-2.26-75-bin
/nix/store/ilhkswnnncfz49lrzkfd9sglp3amik06-linux-headers-4.4.10
/nix/store/xd2mlzvlgmskbyyb33lz2vdq15k74xpr-glibc-2.26-75-dev
/nix/store/796cdc13vzh79c101j9x34llyxk0f93w-glibc-iconv-2.26-75
/nix/store/d5lcw25l1xkdaj034hm2gxn64acb50rk-libelf-0.8.13
/nix/store/xzn1wijp8kk9r6nhcjrhlamdz6i9caar-db-5.3.28
/nix/store/f6pmgza1hha574hm76p98mc2s6gsn3y8-python-2.7.14
/nix/store/ivm3ba9dzw26yggkxlfkxlbly67f35jk-libffi-3.2.1-dev
/nix/store/5bglj2xcnyh54c6jp13mcyrdg2cgc0nq-glib-2.54.1-dev
/nix/store/685105cs828ci90pj112y0dnh7zx1ha4-graphite2-1.3.6
/nix/store/6b12yg3y7dbak7k99fxkz3n0fzaz0r0g-freetype-2.7.1
/nix/store/wpfsqydmgwxbfh3rkslhah2c774c7gmw-nspr-4.16
/nix/store/75ixdg30k57icaxgi5h8v3h9k3l8r8l6-spidermonkey-17.0.0-lib
/nix/store/lwqfv7k2c227d29xjb81dk6lq8h0h0ry-libXext-1.3.3
/nix/store/8nzbr0k8dwvnjac2wili08im3il1rl05-libXxf86vm-1.1.4
/nix/store/8gn2b5vvlazg608cj1y5l4igp9rckmnq-dejavu-fonts-minimal-2.37
/nix/store/aaj5jf73ac4jwv885djxrs4drqkv0jhx-fontconfig-2.12.1-lib
/nix/store/c9pv9kl83134gspxmy6dbq41r1kzksbh-libxshmfence-1.2
/nix/store/imlh65g6gxcj4b9fni46pvzwmpr9czx2-libxml2-2.9.5
/nix/store/ck57nbay428qi5dx3r0fr2paqnxh9jci-wayland-1.12.0
/nix/store/hlhvvc6ghc8l0bwk6rs8grzs6rxdm4fn-libXrender-0.9.10
/nix/store/rbc04km5yfbjwrsn9mzsw1bybmg43s9v-libXdamage-1.1.4
/nix/store/xdqb5gzl5gr9vdi1xshnk53yligpals2-libpciaccess-0.13.5
/nix/store/vvng84xliafz3iwzxbm7cf17niwp00zp-libdrm-2.4.84
/nix/store/q353py5mrssppbfzpamm2n4n79w4l984-mesa-noglu-17.2.4
/nix/store/swi9n1azsvv36bsbpm98pn87zlsm6vi6-pixman-0.34.0
/nix/store/gy1cj8n212pgx400f34615z1cdy1krji-cairo-1.14.10
/nix/store/yiixwpqlnxxisx64q9jb043049751qbp-gobject-introspection-1.54.1
/nix/store/7mdkm7j6kn18zsadkv6g0j2cpwxg8v5r-python3.6-pygobject-3.24.1
/nix/store/8hc2a9khyzn2w2l6vlvqsmh3pmgkky0y-linux-pam-1.2.1
/nix/store/hhn4n31vs8rwj334wyxczf5n3rp4fb4z-libXft-2.3.2
/nix/store/ryn59z81fxiarj12zjxmv1b4j9055hf8-harfbuzz-1.5.1
/nix/store/fzr2i9n9xjh78dajxjj2kcbp1g26qzmw-pango-1.40.12
/nix/store/lj64zydvbdq4gv0bj3bhl3aizas0a8p9-libcroco-0.6.12
/nix/store/8m0pfs9n6k7jbc4jk521czw5blrxb9mr-librsvg-2.40.19
/nix/store/9kv1jgyrpg5jhgwk3i02ryhp5snh8xdy-dbus-glib-0.108
/nix/store/kqj9qj2rgh9jgv006qnpsghbgnjvqs1i-libXi-1.7.9
/nix/store/xvpby6pb0r8hbnjgdglinwzb4ilkp9wy-recordproto-1.14.2
/nix/store/df6c4ard0klpyz6aa37lmc1fbjq4xf0i-libXtst-1.2.3
/nix/store/9s7gl0ndmgwlv8sk9dxsy199yqm46l1v-at-spi2-core-2.26.0
/nix/store/j5g8jhqphdv5pzvsvgrvnygaddas966d-libXinerama-1.1.3
/nix/store/sfkaq45x6isibn64zilng19jagnn15sh-libdaemon-0.14
/nix/store/fkxb1iwy9iz7p5srqdhnaa8rhhhi860g-avahi-0.7
/nix/store/brrqxa283wzcnbm2dlg39frr8475cr8x-libunistring-0.9.7
/nix/store/j4rjrn15yrcybw1yj4iqmqym7srl9cw0-dns-root-data-2017-10-24
/nix/store/v7h2jyc5c8qk3ypli4lbvy66pg5031ra-libidn-1.33
/nix/store/yfnm9yla579w16gwf3biy0ipj0s8v2z1-gnutls-3.5.15
/nix/store/l4k0whw94b4666ws6hxbfhp6q1n2d9dk-cups-2.2.2-lib
/nix/store/m7201cf31zgb2c295irn1a82la83dxf0-atk-2.26.0
/nix/store/mfl11v2qif9l1ib3ld1c275g63wicx2f-libXrandr-1.5.1
/nix/store/rpd9r35pcvyqy86mnln9ig7cmsvwjhj8-libXcursor-1.1.14
/nix/store/xr7hldw8wafls0vl2y68d62ynw0qafk1-libXcomposite-0.4.4
/nix/store/albn8pji19fa6rpa6r1kxydv28iddw0j-gtk+-2.24.31
/nix/store/aq9n99qlrd4mv5xzssgkwcx6vb7ywlvy-python3-3.6.3-env
/nix/store/giav578rb9zgrl1firrkh6p2md2gnf00-at-spi2-atk-2.26.0
/nix/store/shj01cjd8ra57wb9p17n043dmvn1crbm-polkit-0.113
/nix/store/mfkqcsdja6a5m5nxqq2m50nks79ls3g1-gconf-3.2.6
/nix/store/r1ndb8czlf6ybp7bp0dmjqfvlgg10g66-epoxy-1.3.1
/nix/store/wg9hblgn2swhg79qn9qa3xq0v735y9d4-xkeyboard-config-2.22
/nix/store/ry35zgalhin9gfxrdb1l2rdfsqgjpc85-libxkbcommon-0.7.2
/nix/store/shq5c3qh1mdmb3bnfrhnisz0bsq5k1xq-gtk+3-3.22.24
/nix/store/v9izwgkp45n9m7pa04gq72fg2a5vs3i1-dconf-0.26.0-lib
/nix/store/qlkr56zahbxny5f6y8aqb11420p3k3gi-ibus-1.5.17
```
