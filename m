From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add missing depedencies for optional postscript and html outputs
Date: Tue, 13 Sep 2016 16:08:51 +0000
Message-ID: <18541.c246734534@nixpkgs.nixlore.dev>
In-Reply-To: <18541@nixpkgs.nixlore.dev>
References: <18541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18541#issuecomment-246734534
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since people don't want go go through compilation, here's some figures:

Previous, pre-PR groff:

```
23M /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
172K    /nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47
200K    /nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52
4.7M    /nix/store/ly5dbisg2h0k3xnfdbk955m3pc4knvjk-gcc-5.4.0-lib
848K    /nix/store/n62975gpkckivvxvlhg9hjfknspxnkkm-gnused-4.2.2
832K    /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
11M /nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25
49M /nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2
8.6M    /nix/store/72fi79z1bzx3dsi20b9yk9ji547rn4kz-groff-1.22.3
96M total
```

Newer, post-PR groff:

```
23M /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
172K    /nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47
200K    /nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52
4.7M    /nix/store/ly5dbisg2h0k3xnfdbk955m3pc4knvjk-gcc-5.4.0-lib
848K    /nix/store/n62975gpkckivvxvlhg9hjfknspxnkkm-gnused-4.2.2
832K    /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
11M /nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25
49M /nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2
8.6M    /nix/store/wrbnvl7f54g3dg6846c5fkx96br7z75a-groff-1.22.3
96M total
```

Optional dependencies overridden from null-out:

```
23M /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
84K /nix/store/9jplq6zqlfixn2drgq07jgvcabjrmn47-bzip2-1.0.6.0.1
104K    /nix/store/b5mwbrx8cldkchiqgwgkaagw91xfjr89-zlib-1.2.8
248K    /nix/store/rapy57vhj8fckrh7wbpm5fzlls62k6yq-libpng-apng-1.6.23
892K    /nix/store/07fdvyiml8hayl2xs1f7vldn8nlh2gkb-freetype-2.6.5
832K    /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
7.7M    /nix/store/2gy4fv56kldfgn66164mf8mzs4apyvg0-util-linux-2.28.1
128K    /nix/store/52q0f8vw3hwv1nxs5aklqdhd5z5wng8y-libICE-1.0.9
52K /nix/store/08kksvq3nb0lrpdy68cargwp1h0c6q3a-libSM-1.2.2
268K    /nix/store/1f8sgyybjwmrwfjrj7dw23a5nh3srs6i-kexec-tools-2.0.12
32K /nix/store/1v5pbv6wigbs6mqwafnz836rbc278yi6-libXau-1.0.8
492K    /nix/store/d5klvlv75gv1j45mgb754p8zvalykn54-pcre-8.38
52K /nix/store/nairf8pmkk3ax5hzckmczc8cykby53l1-libffi-3.2.1
12M /nix/store/2w47ws7y3a0h50mjvs696naikq1s037p-glib-2.48.2
120K    /nix/store/b80sznavjn4d2615snbs6f0k6ikd5cxr-libdaemon-0.14
80K /nix/store/df62wxiicpwkmbdbazgrs5d7i11473j8-bzip2-1.0.6.0.1-bin
180K    /nix/store/grz1v2hg0spjxxr3055f6kaa4irkr499-gzip-1.8
1.1M    /nix/store/q2xcy4jdyz6x0gy9l2nz92v8w0nv3hvj-cracklib-2.9.6
2.7M    /nix/store/zgb9gjka8irr7qzpzg07qmjvs788w4l7-linux-pam-1.2.1
4.1M    /nix/store/3lfgi76ccvasblgba30vdhf8dqh31yyl-kbd-2.0.3
760K    /nix/store/69iykf477y3zdillsalp423xvj7ccsjg-libgpg-error-1.24
172K    /nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47
200K    /nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52
320K    /nix/store/7dmr0yz2cvzwv4hz5r6icq1d56fkqvw0-audit-2.6.6
64K /nix/store/fnahgqckc0y2hqm6sczlipl0jmkdb5zp-libmnl-1.0.4
296K    /nix/store/aiqnxb5ibschwxxvcv721yymy6g8wpdf-libnftnl-1.0.6
2.5M    /nix/store/9z2j15dpph32n892vhv60vl4nj4vxcmc-iptables-1.6.0
32K /nix/store/jl096lkakas4vc79v1w7znxlv8zv34fx-libcap-2.25-lib
464K    /nix/store/km57p888vjl26rp847x31spv6g8q63g9-lz4-131
400K    /nix/store/zgdgh3bhiqnxdfpsh9wsq2ci7f47xmp4-xz-5.2.2
404K    /nix/store/mhzr9xlfld8a8c692zmdls8yz0y7apnv-kmod-23
4.7M    /nix/store/ly5dbisg2h0k3xnfdbk955m3pc4knvjk-gcc-5.4.0-lib
684K    /nix/store/r6xfg8m89ir4kl55r8kny0fm9nbqv3n8-gmp-6.1.1
484K    /nix/store/cvli04kwqqdhqclf3qhhqs9fjp0j5chl-nettle-3.1.1
660K    /nix/store/gm42angcsdnlgl7gmaw6vg5j1gbzq5p1-libidn-1.33
96K /nix/store/zfp01diq6d6lh4x7jlh2x9mg0blcs1mm-libtasn1-4.8
832K    /nix/store/h9mfnk9qzfrivqxks12p0nfg7nixxyv0-p11-kit-0.23.2
1.2M    /nix/store/pcpysnvhqa8rlfpgynh9vdjwr9z9jqa1-libgcrypt-1.7.3
3.4M    /nix/store/d43hh4jwqfssx536ga1gkmi5yjahbrll-openssl-1.0.2h
780K    /nix/store/6m5jnnr17050jf069dz66c26wc9l7w4m-libevent-2.0.22
196K    /nix/store/nq9bc7x8r8xh40yprwdrkbxhmigazwz0-expat-2.2.0
700K    /nix/store/mvgwfq7phz44gyqnisqh14315q10ps9g-unbound-1.5.9-lib
2.1M    /nix/store/zknp8iqnl56fm3b35h8g8m377dj3klqn-gnutls-3.4.14
484K    /nix/store/p10d0iir42g2p4ksmv207ci15b53zyca-libmicrohttpd-0.9.50
372K    /nix/store/s5pi8drrgccvdh8vyh5ac4xjklvhhwqg-libseccomp-2.3.1
452K    /nix/store/sflgzwa6wf01dwlkqkfjrjq8x32cnivz-libapparmor-2.10
4.2M    /nix/store/xsxy52yriiyvncmds81swv1wgzr5c65c-util-linux-2.28.1-bin
11M /nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25
20M /nix/store/kiwgp5l231mp9ww6f25wcnlch8zhpf2l-systemd-231
40K /nix/store/ha1awfhfl8107qgj77g4clc040668f93-libXdmcp-1.1.2
1.4M    /nix/store/5aynbql83399hzarhakl34qy0mc7k666-libxcb-1.12
3.5M    /nix/store/nb7fyqhbn2nnlhafj794gy0d934fr0js-libX11-1.6.3
452K    /nix/store/mapf2l9687i01gc0360zda4jsriby7c5-dbus-1.10.8-lib
2.3M    /nix/store/2izwslipwk1sfwjj49nky6ldcds39aq2-avahi-0.6.32
164K    /nix/store/6j8mspcibs6i8gw85wgdxy39lh4xmrg8-libudev-231
128K    /nix/store/2y91si0gln291mqwhh0dlcl8slm8qxzd-libusb-1.0.19
1.7M    /nix/store/4hz6xc0jfxjxmfg2vad2fbhqr4lzy0hg-libxml2-2.9.4
136K    /nix/store/5jhqknkyld4x6600rhpxpvv75aj4myw1-ijs-9.18
156K    /nix/store/5yqx9rcw6ba9x94pxdnmyl3b262a4df4-jbig2dec-0.11
420K    /nix/store/9ayimbrxsabjizb4dfr1x1fpxwab9v75-lcms2-2.7
49M /nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2
388K    /nix/store/a84gdmnjyq0vqxb92rfal6ygp87qh657-psutils-17
756K    /nix/store/vg3768b7qpswbvr9y22kih7z19wd9wmv-dejavu-fonts-2.37-minimal
300K    /nix/store/f3cwgavmw57jf5xqmk2ph76mxniv0y0y-fontconfig-2.11.1-lib
1008K   /nix/store/kdidblihz9h2nkj99s3413ll2bjgabyz-libjpeg-turbo-1.5.0
540K    /nix/store/hqyp1xgafs051kka3ym7p4pqm7pcfccz-libtiff-4.0.6
100K    /nix/store/pqmrwpp0xgpbv9131d069428ybql9aan-libpaper-1.1.24
15M /nix/store/kwmk49pynx7ri141wc5b2dszw0yfs4g0-cups-2.1.4
6.4M    /nix/store/qnn21pmnnwkfs2k90j4vjlminhjw2nls-ghostscript-fonts
38M /nix/store/mxrf2rpg42vvc8ardn50a14b2g0w6vcj-ghostscript-9.18
848K    /nix/store/n62975gpkckivvxvlhg9hjfknspxnkkm-gnused-4.2.2
7.6M    /nix/store/wy76jjgad7xhad6rvdplbcmixky83k3f-netpbm-10.70.00
9.9M    /nix/store/j1zfynp2aqa1lpm01br1h1lrzdh5xsps-groff-1.22.3
247M    total
```

So, the base system remains unmodified.
