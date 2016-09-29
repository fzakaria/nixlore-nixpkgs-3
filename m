From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble building libreoffice-fresh (5.2.1.2)
Date: Thu, 29 Sep 2016 09:09:00 +0000
Message-ID: <19071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19071
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello,

I have trouble building libreoffice-fresh from the latest nixos-unstable. A single assertion seems to be failing:

```
/tmp/nix-build-libreoffice-5.2.1.2.drv-0/libreoffice-5.2.1.2/sal/qa/osl/file/osl_File.cxx:284:osl_FileBase::SystemPath_FileURL::getSystemPathFromFileURL_005
assertion failed
- Expression: ( ::osl::FileBase::E_None == nError ) || ( nError == ::osl::FileBase::E_NOENT )
- In deleteTestDirectory function: remove Directory file:///tmp/????'??zhgb18030

getFileURLFromSystemPath('c:/tmp') deliver File URL: 'c:/tmp', error 'Success'
getFileURLFromSystemPath('file:///temp') deliver File URL: '', error 'The format of the parameters was not valid'
getFileURLFromSystemPath('//tmp//first start') deliver File URL: 'file:///tmp/first%20start', error 'Success'
getFileURLFromSystemPath('') deliver File URL: '', error 'The format of the parameters was not valid'
Attributes: 
Total space: 2859692326912
 Used space: 24396955648
 Free space: 2835295371264
max name length: 255
max path length: 4096
osl_File.cxx:284:Assertion
Test name: osl_FileBase::SystemPath_FileURL::getSystemPathFromFileURL_005
assertion failed
- Expression: ( ::osl::FileBase::E_None == nError ) || ( nError == ::osl::FileBase::E_NOENT )
- In deleteTestDirectory function: remove Directory file:///tmp/????'??zhgb18030

Failures !!!
Run: 67   Failure total: 1   Failures: 1   Errors: 0
which: no gdb in (/nix/store/iig5kfv6x5i12byh3qydikqwxv7pz71p-ant-1.9.6/bin:/nix/store/92h5y2hva4bjxxhicfshikhnjvaxzh5r-perl-Archive-Zip-1.16/bin:/nix/store/14x0fvyskxh8wybg5jkchjz7yyb507cz-autoconf-2.69/bin:/nix/store/6i6ag5i6hydpam8437zgfr6s264l7m2n-automake-1.15/bin:/nix/store/a51k2kh59ps6gki8i0k7npwwy7hhj1vl-bison-3.0.4/bin:/nix/store/hcwsdhbpg57gdw5fwqjw52rc1q3ml4xj-gnum4-1.4.17/bin:/nix/store/y0rywl5dns9bxnkfhrwqxd01d8bhci35-cairo-1.14.6-dev/bin:/nix/store/6lcyv964bl4b424jsr8pkqi17yfhncnl-freetype-2.6.5-dev/bin:/nix/store/df62wxiicpwkmbdbazgrs5d7i11473j8-bzip2-1.0.6.0.1-bin/bin:/nix/store/rv2iwsydhjy91j83p2b7x6rcp85ry25j-libpng-apng-1.6.23-dev/bin:/nix/store/slr3sc0q2k7vj1mrh0zrlhikwfyzpnad-fontconfig-2.11.1-bin/bin:/nix/store/ad7nc2qjgi605xgcy2sk3zwdprss9c2s-expat-2.2.0-dev/bin:/nix/store/q6026qj2hgnys8980rydp6ymgliwlsnj-glib-2.48.2-dev/bin:/nix/store/g2f08f2gb4dpc2l0g57jy6yp26bfc4hj-glibc-2.24-bin/bin:/nix/store/8v9g5i6r1b0nfrdqlfl4k1qf43b8a244-perl-IO-Compress-2.063/bin:/nix/store/gkswx7ban47mahrp4shgdlj2s44jv6qj-cppunit-1.13.2/bin:/nix/store/7b2v0xj7qnn73k664cdk4xikcw96b865-cups-2.1.4-dev/bin:/nix/store/i4lzi10v9jj1gagd1xlxfhcxzclqmmhy-cups-2.1.4/bin:/nix/store/h1k0rzwgw2fqia2hbxnpa3sc3ivwdlcv-curl-7.50.3-dev/bin:/nix/store/378q0pxhg1grvg9h24fqkgdmv8lszcrb-nghttp2-1.10.0/bin:/nix/store/47ddkjfrphqp8zxd8cq9xa10l0xr8qkv-openssl-1.0.2i-bin/bin:/nix/store/ah0f5vpbk2mvhdf7saf5nrj9a97prflg-curl-7.50.3-bin/bin:/nix/store/xgaq1c135r0ibhl64s3bjjm4vcg0nmka-db-5.3.28/bin:/nix/store/n1f6yb0a9z1jrisaslw2nmpfj50wzkv4-dbus-glib-0.106-dev/bin:/nix/store/dlb4qly432vngv26hpx2l9dwf3hdz7mc-dbus-1.10.10-lib/bin:/nix/store/ahiw9i9m20a7r0vpj5c8bcq2a69i7bkg-dbus-1.10.10/bin:/nix/store/wp3n6h288f3r0byispmin9wfz28m5ymc-file-5.28/bin:/nix/store/c9qppbv0ahx2njc8wmjia4ac2xs42c6h-flex-2.6.0/bin:/nix/store/ydpwfbbngyjbmyj5jrjfyhd92js0900v-gconf-2.32.4/bin:/nix/store/3i7lid7919nm51zcvgfv3yvrz39bj991-getopt-1.1.4/bin:/nix/store/bz3xxk70gwmdy7m6wpj6fn9fjdlxa220-gnome-vfs-2.24.4/bin:/nix/store/1fcbb9rayz7kd302nlwi3rgfwhy9sz9a-gperf-3.0.4/bin:/nix/store/ypzcl5bgib7vg1kcyc5hhsvg0yd8j11r-gtk+3-3.20.9-dev/bin:/nix/store/hnmw7gfn4yqg9jhgdv5msrwr4bwrxmyy-harfbuzz-1.2.7-dev/bin:/nix/store/d9x90y1wk2jasc912m4llm3m0l0ynyd3-graphite2-1.3.6/bin:/nix/store/1z7kd371q8ny61w6sq9n13ad29y7wcy4-pango-1.40.2-bin/bin:/nix/store/z5aalvk3plda7ayvfs2ygsb38bjkzvxm-gdk-pixbuf-2.34.0-dev/bin:/nix/store/b9xqs183xqk8rqgqy9n8qgf1085z887z-libjpeg-turbo-1.5.0-bin/bin:/nix/store/ps4vswwmmasqffpxrd1rj68xrs9kw63h-xz-5.2.2-bin/bin:/nix/store/lrsxlrfnphczh5nk7xh36ap1q9ncksk3-libtiff-4.0.6-bin/bin:/nix/store/m6721ml0lbwgzf682lp33wm2c7wy9lfk-jasper-1.900.1-bin/bin:/nix/store/ja9278y7x39y9invjjjv73pq9w2qmv12-gobject-introspection-1.48.0-dev/bin:/nix/store/547kd76pb6kw3s8di7hpwkbfljn03bm6-wayland-1.11.0/bin:/nix/store/hy72h2ysqn45vzkm71a2wzz8mllb03yr-gtk+-2.24.31-dev/bin:/nix/store/2s6rncmahmiy2cf67xq5hs889khdd07i-hunspell-1.3.3-bin/bin:/nix/store/y08szxwv2lry8108kmhgr9szz3rv252m-icu4c-57.1-dev/bin:/nix/store/1gmxrra9l00a9gphl4v9x46j6k4wap41-openjdk-8u122b00/bin:/nix/store/6xbdn1i219q5v10wsa3yg7iryrykrnvp-openjdk-8u122b00-jre/bin:/nix/store/0zlpjmzsh6cfwqnzi2fp3p1syy2wprc8-lcms2-2.7-bin/bin:/nix/store/wh5gapd94as5v7q6jh0kfgj3gngq9xcg-libcdr-0.1.1/bin:/nix/store/xcqs9hprh258ayw5rk17dwwj6i6919jp-libexttextcat-3.4.1/bin:/nix/store/kyngr0clxpp5cgdgwr2d7cvi1xlj9nz3-unixODBC-2.3.4/bin:/nix/store/4jzpavp24l8i8lrv9jsshn1bgi2wwidv-redland-1.0.17/bin:/nix/store/z66nccj46yfbmdrii1x4q5ril2c3cja8-rasqal-0.9.32/bin:/nix/store/1g6xv2d1h0ak6i6w793hdkscvlzckw3v-raptor2-2.0.15/bin:/nix/store/540lawsl8pvas55d7wcp6y14jgf6niki-librsvg-2.40.9/bin:/nix/store/4hgyyq813qwl0rmlpp903drizyy9r3fr-libsndfile-1.0.27-bin/bin:/nix/store/bjm2xsi6flal0pazx6x16zqkn7j1dgya-libvisio-0.1.3/bin:/nix/store/1fbz4gks1z57w7fqrqf3d9ld4370jzks-libwpd-0.10.0/bin:/nix/store/64had77yb4czxplz3x0fzii10cyg1235-libwpg-0.3.0/bin:/nix/store/64s9gzxswakgvlv6qripg9067vs8yamn-libxml2-2.9.4-dev/bin:/nix/store/8ibw339y1y01lhqlmzgksdfs0xnq74i2-libxml2-2.9.4-bin/bin:/nix/store/my0jwbnl41zj9g9308piik3zqza72hdj-libxslt-1.1.28-dev/bin:/nix/store/8zan1ybcjvch0l51nvfy7pdsnibda3ix-libxslt-1.1.28-bin/bin:/nix/store/jhjp9hvc60nv9y94wga5jgfyxv6i2z93-mythes-1.2.4/bin:/nix/store/icgsmw345m8a01kia7733s13wsnhxj4k-gstreamer-1.8.2-dev/bin:/nix/store/p5yfkjdz83a20n5xcnlzc1dx8v4lf5rq-gst-plugins-base-1.8.2/bin:/nix/store/mcfgwhg7fsa6ir0wsrlb9n6mbr75vba7-neon-0.30.1/bin:/nix/store/4k6cls79q273iz6rnb0m3gjcvpikk3y9-nspr-4.12-dev/bin:/nix/store/zmh39svshaaarg557860ph49vryq9qha-nss-3.26-dev/bin:/nix/store/y94klvbk2g7dcm01sv4mqmd64b44f6s2-openldap-2.4.44/bin:/nix/store/kipqr96s7j2lbz7sv0i0nhbzyfqzr5jl-ORBit2-2.14.19-dev/bin:/nix/store/nd941drjnxv18w3x935c9ifysshcramz-libIDL-0.8.14/bin:/nix/store/lzp0xnplwkwd9n0mxl2z1vfdrx18cfg0-ORBit2-2.14.19/bin:/nix/store/zgb9gjka8irr7qzpzg07qmjvs788w4l7-linux-pam-1.2.1/bin:/nix/store/xcp6lrq3ynj75cqcyy7b32jgizf9jr4b-perl-5.22.2/bin:/nix/store/pkymfih8lf7j3ib6bfab7srri4xiyw34-pkg-config-0.29/bin:/nix/store/7fai9dvr5hw2sm8r0ydxwl8jd8pi6sf1-openjpeg-2.1.0/bin:/nix/store/81bkc6gkwsap5nvnfgmsc495xrmji7z4-python3-3.5.2/bin:/nix/store/plmjnwxx67719qigzykdnyph90fxgaya-sablotron-1.0.3/bin:/nix/store/f5gvf7y0ndw4vhx0xzm8qvj82248icsg-sane-backends-1.0.25/bin:/nix/store/8gyb04qrda6m7bv8h1hxhjji5nk7jk24-unzip-6.0/bin:/nix/store/gv2l36hpvqdfhfb3q0m3xhajxcfpfnri-vigra-1.10.0/bin:/nix/store/kq4rqadc3jxyxg57qdil2h9zjkrlg1m9-which-2.21/bin:/nix/store/ld83bw8m63mjj8vl5hsbc2dgy381rnyn-zip-3.0/bin:/nix/store/3ps171z22npsq91bbdrgr2vs1dbv8a42-bluez-5.28/bin:/nix/store/zrkhslp2cw01k9h9mnwr1655l8d588nk-libcmis-0.5.0/bin:/nix/store/wcwmva0l2lndgksr13z502dggb2mv7zg-libwps-0.4.3/bin:/nix/store/8zbfmyqqyxyqdhqgc1mki52cbwiq4hyj-libabw-0.1.1/bin:/nix/store/2nb7a9jjsp7rhyy6ram8g4jzdawapzfj-harfbuzz-icu-1.2.7-dev/bin:/nix/store/hgg7s8mmrlm2i8wg5g6n791frb91p0ik-libe-book-0.1.2/bin:/nix/store/n4lyr6kl9llv7jz63x8dha4smaaiag9z-libmwaw-0.3.8/bin:/nix/store/ljjh4vian0kqxxyy5zrvc2siscir658b-glew-1.13.0-bin/bin:/nix/store/yfm40v49qvfmh1mfn6syd931807jbk1n-ncurses-6.0-dev/bin:/nix/store/m4fscyf6j97wh5yfi6gww86x79jsw321-ncurses-6.0/bin:/nix/store/g9w1kpapy0m9wxf0hk88w9lkvr2d756g-CoinMP-1.7.6/bin:/nix/store/5fspf9r0mgszjv18558qdybvqj3cqavb-patchelf-0.9/bin:/nix/store/3xm6wyj5q6176mg7j889xarr4y3ppaak-paxctl-0.9/bin:/nix/store/45qrn064f92kfxnjg99z39zxda671h6f-gcc-wrapper-5.4.0/bin:/nix/store/hxj3mhv9cwnapzay50dwin8p05s0k89a-gcc-5.4.0/bin:/nix/store/v77miigq2dx55ga1hxfv3k7v9a873472-binutils-2.27/bin:/nix/store/g2f08f2gb4dpc2l0g57jy6yp26bfc4hj-glibc-2.24-bin/bin:/nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25/bin:/nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25/bin:/nix/store/8rd2k2l4q2zyqin7whdafsxq15q9x94j-findutils-4.6.0/bin:/nix/store/zn2qs178hg6qw4q8f9sycbx1lffzih9r-diffutils-3.5/bin:/nix/store/n62975gpkckivvxvlhg9hjfknspxnkkm-gnused-4.2.2/bin:/nix/store/8d1n7sv4fbjf0rbn0xaczja2py4iqm25-gnugrep-2.25/bin:/nix/store/z0am4hm801fp5mljiyfyhc83dgdn6snm-gawk-4.1.3/bin:/nix/store/blzs121zpxzms8axnblp1pbbzphrsb2r-gnutar-1.29/bin:/nix/store/grz1v2hg0spjxxr3055f6kaa4irkr499-gzip-1.8/bin:/nix/store/df62wxiicpwkmbdbazgrs5d7i11473j8-bzip2-1.0.6.0.1-bin/bin:/nix/store/ki0hf18f6dwbxxv0xasq0ikb3cc5mx2a-gnumake-4.2.1/bin:/nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46/bin:/nix/store/xw96gj588dy7y0b9mbg0zl7vqq402qbs-patch-2.7.5/bin:/nix/store/ps4vswwmmasqffpxrd1rj68xrs9kw63h-xz-5.2.2-bin/bin:/nix/store/1gmxrra9l00a9gphl4v9x46j6k4wap41-openjdk-8u122b00/lib/openjdk/bin)
```

I am using ZFS and /tmp is a tmpfs mount, e.g.:

```
  fileSystems."/tmp" = {
    device = "tmp";
    fsType = "tmpfs";
  };
```

Could that be the issue?
## Technical details
- System: NixOS `17.03.git.e5ca468 (Gorilla)`
- Nix version: `1.11.4`
- Nixpkgs version: `17.03.git.adfcc2d`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19071
