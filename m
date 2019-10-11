From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Fri, 11 Oct 2019 09:24:08 +0000
Message-ID: <70352.c540988971@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-540988971
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think NixOS has an obligation to enable every systemd feature. Just because upstream feels that systemd needs to be docker replacement doesn't mean we *have* to impose that bloat on our users.

> What is it that makes being dependent on gpg bad?

Let's have a look at the dependencies of gpg:
```
$ nix path-info -rs nixpkgs#gnupg
/nix/store/0m9rsg8dqsr7pq0i42qr6in8lfrqqyvn-libcap-2.27-lib                   26936
/nix/store/0mccp18aa10j1v1lh3z3ajf1ivhm7c3j-libsecret-0.18.8                 594888
/nix/store/1a037dsgz0615j1hf9nshmpykc7qj39l-libtasn1-4.14                     89824
/nix/store/1k9nbcb6avap3c8jcnvabkdgj86wj3vv-libXdmcp-1.1.3                    32920
/nix/store/209bk6hiw0vdlg465qirycz59f6l0ls1-libICE-1.0.9                     118400
/nix/store/22mmqqgdhzrs7l9vv324knbsz4zbwycp-libksba-1.3.5                    262496
/nix/store/234i6czbva9dzwv3y4w0z9rr5p72m4g6-npth-1.6                          49792
/nix/store/2s3p317phvigx5zad2z7drvbspp385b9-libevent-2.1.11                  896840
/nix/store/3s5i0n6575jcbr149qnqwmqd12d4z737-libXfixes-5.0.3                   35416
/nix/store/4fl608fn4wfijpwp9dyiq3jm94v5s1yn-pixman-0.38.4                    799944
/nix/store/4kcacmw8klsv7fb5vb4fbp3wpaygmrbx-fribidi-1.0.5                    236256
/nix/store/4lyz1axsd4qqjzy580nxwpag476iagjd-pcsclite-1.8.25                   89760
/nix/store/51ac78a3jszrq4iss9fs5rlr1w1hg39c-pinentry-1.1.0                   323536
/nix/store/5573j8178kmyz3qxsvx25snrn0i92ghk-cyrus-sasl-2.1.27                622368
/nix/store/5dn03xfw3wimm78nfpg67p1zj1025sbc-bzip2-1.0.6.0.1                   80912
/nix/store/62ar9xmrlcnlgmwgfi77xz6bq1180vhi-zlib-1.2.11                      132608
/nix/store/63jwkphcgl7yzcx168yns0540f2c4msm-keyutils-1.6-lib                  42016
/nix/store/690qkhaj8mvr6ax949gz16a69wn5fcxs-libX11-1.6.8                    2780096
/nix/store/6friwcmy1yck5jh7l2nrd1503igafqsg-libpng-apng-1.6.37               256424
/nix/store/6hfmcn72gh0nd9dws8zyjy6264v0la9n-libXft-2.3.3                     123504
/nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27                     28147008
/nix/store/7hmm5sawx4mbb9jkczjgrn0gm96681qy-libtool-2.4.6-lib                 58080
/nix/store/7yjvankj7vvi22i2maf4crvpri5563jn-pcre-8.43                        497624
/nix/store/87qbb6wv1mk8a79qlzkhx8ql85l4npnn-graphite2-1.3.6                  307960
/nix/store/8kaqqz7x3fgyy84wn2zpbpkmdzvrm6x6-p11-kit-0.23.16.1               3643704
/nix/store/9sbsiqlsp3lclcksz1p5qjki2maamail-libXinerama-1.1.4                 22920
/nix/store/a2gqcm6dkr44x3dh370pbhdg63hh38cb-gtk+-2.24.32                   28310240
/nix/store/agc9nn5r0jm399lsfm0rx3m1gv40frsr-libunistring-0.9.10             1634416
/nix/store/aldz750xb5k96mzxg4l29dsip28b376k-glib-2.60.7                    12582496
/nix/store/bkpfgh57ijkfigx8kagiv9svr3cch77y-libXi-1.7.10                      82344
/nix/store/cbcbgz17zdhbsbj8fvmqv6hf6y8p13sx-pango-1.43.0                    1537968
/nix/store/ddx5p19qh2wdh7f7h7g5xm4cgsq6dnra-libSM-1.2.3                       46752
/nix/store/djsipbpa5v8pnspcjdwfqw805y3r8qkf-atk-2.32.0                      1304816
/nix/store/fgjjmczbhr6m043p14yikshxah0iwnd9-gdk-pixbuf-2.38.1               3105344
/nix/store/fgmkgmbmir4s2581w3m11idij649szdi-avahi-0.7                       1751272
/nix/store/fiac1v6mm0vhqw5qdjl6fkdzy21adv84-dbus-1.12.16-lib                 451368
/nix/store/h8gj0h3kjf2p449ks9yx9mq3k8ml0zpv-cups-2.2.12-lib                 3838272
/nix/store/hh2n0fhhwkyc01285wry1krlmyljn0dg-fontconfig-2.12.6                 93008
/nix/store/hir1khmcll26mjw30lvabn46bjwi61m9-libXcomposite-0.4.5               26216
/nix/store/hl3arlx4r35d6ygg68zix49k4z66gdlc-dejavu-fonts-minimal-2.37        757824
/nix/store/i945gbylyzlz5gcdsj81vfbaz9yji37w-lz4-1.9.1                        496608
/nix/store/im6s5xh2rnl9mp7fd11g8b4lhhlxpc8h-openldap-2.4.48                 4203992
/nix/store/isg5d6rh4zdva16hxs7qg6k1s96v39mx-sqlite-3.28.0                   1245824
/nix/store/j2p1qjbajqfb95ba3dqgjbsknipknikk-gmp-6.1.2                        698784
/nix/store/jfwhd03syvpaclfphj41zyaf0lrhp2hz-cairo-1.16.0                    1919704
/nix/store/jssgml4p8vzs7ic5cqy7hh48m57swdb9-dns-root-data-2019-01-11           4480
/nix/store/jsx6f89kxy4apq8w9y434rf5mjlsawzi-nettle-3.4.1                     513144
/nix/store/kc2577vmldwr2546k9p7nj5h8r5ar318-pcsclite-1.8.25-bin              151224
/nix/store/kci1jrp2m4srzgypfyk4flh1s6r622zx-libusb-1.0.23                    136688
/nix/store/kglyaag9larw9hc1pc7iybzj1yzyy5x2-libassuan-2.5.3                  100472
/nix/store/kszi9vwy4ra7zya9gnqg3rgla81mkcx0-util-linux-2.33.2               1658096
/nix/store/kvia4rwy9y4wis4v2kb9y758gj071p5v-ncurses-6.1-20190112            3488416
/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23                    1321096
/nix/store/l9g11dsdj97d5q0747bqjacrakyrf8dk-db-5.3.28                       4119360
/nix/store/n7i4v3zz3xqg94w2wavdxj77g3gr18if-expat-2.2.7                      297352
/nix/store/nair5j8i8p9ik286ijkhyaip9nychsvy-libjpeg-turbo-2.0.3             1503872
/nix/store/najvrr9mppdrgjh529l79w8px36wn58z-gcc-8.3.0-lib                   5719760
/nix/store/nrnnvdy72487sv5n83qa04lafbl6nbcl-openssl-1.1.1c                  4188016
/nix/store/nw2xbfq1lb797fhv9w44in6cvwwyncr5-libglvnd-1.0.0                  2157760
/nix/store/pdpgm7h0mcbc9xidn0x1xyzcbqdzn2ad-libgcrypt-1.8.5                 1261064
/nix/store/pgnn8s912q6ps1byyp7kg3prw8hz8yv1-libselinux-2.9                   592312
/nix/store/q1k669np0apc4h48aikwa771gzl8d02n-libXrender-0.9.10                 55344
/nix/store/q8796x08wb1cmzqg5b6mx6k1k0kcxp8i-libgpg-error-1.36                718080
/nix/store/qq4jlc0q1spcgahjq2rinwqfx7hiwyc8-gnupg-2.2.17                   11268976
/nix/store/r0hyzrwj90mk0cxr5lrxxkcnl28j1g8d-unbound-1.9.3-lib                902928
/nix/store/r8q7p0jm2b1wg6rncr7y0fz0v39xhjam-gnutls-3.6.9                    2838224
/nix/store/ramhsw6khg128qvysraqlagcw8klg1ii-libXau-1.0.9                      24584
/nix/store/sc3wwzzy17xnzm2d9m5ydv098k6c2vy6-systemd-243-lib                 1710104
/nix/store/v0dy9gcr12vf63lyq69nrpgzm3yz5wlz-freetype-2.10.1                 1951008
/nix/store/w0zf7fmfs5ml7csscrmd0m89s0wzmr5x-libkrb5-1.17                    2389336
/nix/store/w1bkhjdgxx1q8qf0wfkdhkz50ygm0rra-libXext-1.3.4                     96960
/nix/store/wmlvk1gim9plg5719i02zykyajlka72y-libtiff-4.0.10                   568144
/nix/store/xm3qkbj31z8jza3a777wa7wxcg6c578l-libXcursor-1.2.0                  66688
/nix/store/y1kwd5gvczaw7if610gvcqci5fiwn5zg-harfbuzz-2.6.1                  1624096
/nix/store/yk3aqhhw3jj0sj9nzqs7vhjx9cwjlb78-fontconfig-2.12.6-lib            328248
/nix/store/yk8lp0x7sml42gaf9gfkr6cwx99glz7b-xz-5.2.4                         341056
/nix/store/ymb2qb76a6mr2gnn848yyfyrmn35kj6a-jasper-2.0.16                    985488
/nix/store/ynmrvr48grbwcr9nhv80indfndzwyg4r-libxcb-1.13.1                   1400072
/nix/store/ypdfsafs91j486cvlqi7p02a3rglakb0-libdaemon-0.14                    70760
/nix/store/z39757pg1gp5lgkxcn0yv6nv4lgmpnad-libffi-3.2.1                      51368
/nix/store/zd97p80q3nb662128ildvscnzmk0mrvc-libXrandr-1.5.2                   64928
/nix/store/zpav4lfjikaz21qkyq3hnaxsa9a7kqzy-readline-6.3p08                  396016
```
So depending on gpg means pulling in X11 libraries, Cairo, fonts, Avahi, GTK+, OpenLDAP and a bunch of things where I have no idea what they do. (This mostly seems to be because of gpg-agent / pinentry, a program that doesn't work for me half of the time...)

Of course this is all transitive, so any app in Nixpkgs that has a (transitive) dependency on systemd will now depend on those things. (Though usually it's a dependency on `systemd.lib` so maybe it's not too bad.)
