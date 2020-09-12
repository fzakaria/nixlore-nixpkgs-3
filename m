From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lazarus: Unable to compile any program
Date: Sat, 12 Sep 2020 19:04:11 +0000
Message-ID: <48871.c691532193@nixpkgs.nixlore.dev>
In-Reply-To: <48871@nixpkgs.nixlore.dev>
References: <48871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48871#issuecomment-691532193
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't compare with the version on my machine at work but this is what i have/did. I believe I did nothing wrong there?
```sh
nix-env -e lazarus fpc gdb
nix-collect-garbage -d
nix-channel --update unstable # https://nixos.org/channels/nixos-unstable
rm -rf ~/.lazarus
nix-shell '<unstable>' -p lazarus fpc gdb which --pure
```
```
[nix-shell:~]$ realpath "$(which startlazarus)"
/nix/store/nr1wrkl9mh329w4hbi2ajmqfl09jxllp-lazarus-1.8.4/bin/startlazarus

[nix-shell:~]$ cat "$(realpath "$(which startlazarus)")"
#! /nix/store/hrpvwkjz04s9i4nmli843hyw9z4pwhww-bash-4.4-p23/bin/bash -e
export NIX_LDFLAGS=''\''-rpath /nix/store/nr1wrkl9mh329w4hbi2ajmqfl09jxllp-lazarus-1.8.4/lib64 -rpath /nix/store/nr1wrkl9mh329w4hbi2ajmqfl09jxllp-lazarus-1.8.4/lib  -L/nix/store/msp4hm62a75pdidlc3s2ymma2g5hsjjk-zlib-1.2.11/lib -L/nix/store/j2fdy70n25zaws892dc95yhj0gfhdxg6-libffi-3.3/lib -L/nix/store/kpmbp2nlwzf6cdgq37phlf5kfdz8dbsv-gettext-0.20.1/lib -L/nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib -L/nix/store/ipcp5xyxmmzdz5z7q3x574si2j7j7py2-bzip2-1.0.6.0.1/lib -L/nix/store/i3h1q2qpawskwiq4slr6fcs682qilnx6-libpng-apng-1.6.37/lib -L/nix/store/02rs7pbcc06pxzf0fn8d1va871p11pkp-freetype-2.10.1/lib -L/nix/store/71v85g151amsy5n8lyd6ifz3vc58cw42-fontconfig-2.12.6-lib/lib -L/nix/store/5plfk3s66fmfwg1nz0f9n4qkai3fvjj9-expat-2.2.8/lib -L/nix/store/kj93f118rkph69jnq0f7p37a2kvm1lnb-pixman-0.38.4/lib -L/nix/store/zymrgrmjlng0k4i3iimfsf7ff0v9031n-libXau-1.0.9/lib -L/nix/store/6vq8wp4576hbdfgb44zvmmrykr0w2frl-libXext-1.3.4/lib -L/nix/store/6wffq43p7ygy6rpdcn4hj5mm33077d3n-libxcb-1.13.1/lib -L/nix/store/7563czahvq56fq3a486w2x2vr9r63j1g-libX11-1.6.8/lib -L/nix/store/ivswcs2vby9qwjkqakmvgc5d7xvwzvsk-libXrender-0.9.10/lib -L/nix/store/w7b15ysa0wj5bdz603j0wpswi95vv5np-xcb-util-0.4.0/lib -L/nix/store/r5qgnl2c62lqfdcl5k7h800id09gbx1s-libGL-1.2.0/lib -L/nix/store/hrx2rjnlg54aq2qmkxli5vhpx7hv84ln-libglvnd-1.2.0/lib -L/nix/store/mxbnwpvybajzmb8gfnwgx1l2whi1zs8q-cairo-1.16.0/lib -L/nix/store/00k421jja9ydjqmv8kxd4i2gz8kqkmzp-graphite2-1.3.13/lib -L/nix/store/klm9hqw401x1rhhlfgkmjfaglwxmm784-harfbuzz-2.6.4/lib -L/nix/store/n2baq012wy4wz2wgp9zh5mbfs188cisd-libXft-2.3.3/lib -L/nix/store/flvlzs0z0fnc1zsnr9241biz7xwlmpc4-pango-1.44.7/lib -L/nix/store/qqlqsvnv9wgy27kn3rml3kmwcx5276fa-libjpeg-turbo-2.0.3/lib -L/nix/store/jj7dqm9m5cav4gqmwqpkf1z66g0ipwv6-xz-5.2.4/lib -L/nix/store/29blaaqpggzx0ypka5w0vg5yp7gmdyb5-libtiff-4.1.0/lib -L/nix/store/zc66pg8gzxx7i5s7jc4cr3nkyx8vsnk2-gdk-pixbuf-2.40.0/lib -L/nix/store/z3pjmsmk60wg3bklnndra12g7lgq3fik-atk-2.34.1/lib -L/nix/store/dblfpplb691ak9cx2nckzl8w2yncw5n7-libXrandr-1.5.2/lib -L/nix/store/s1rmmz59zfw5ag5pxphp9bvw2l7nmr84-libXfixes-5.0.3/lib -L/nix/store/vj2nf90f8fpazr28dcvja0bdqgfrmdjk-libXcomposite-0.4.5/lib -L/nix/store/5zdq8wgpmbh3ykqg2d7iyizw0s3xvn9y-libXi-1.7.10/lib -L/nix/store/l1q8vn3dsb3v6hqchdsnb90j7bhi8c3n-libXcursor-1.2.0/lib -L/nix/store/4hy92mxpkqcjpwjlfvd69cgvpgy2klim-libXinerama-1.1.4/lib -L/nix/store/447im4mh8gmw85dkrvz3facg1jsbn6c7-gmp-6.2.0/lib -L/nix/store/0rxcijs07fy1vbnq3axysc1ygvha6rh8-cups-2.3.3-lib/lib -L/nix/store/1p3invbqmnhs6078w4jrl9fi4wwzl7lm-gtk+-2.24.32/lib -L/nix/store/msp4hm62a75pdidlc3s2ymma2g5hsjjk-zlib-1.2.11/lib -L/nix/store/j2fdy70n25zaws892dc95yhj0gfhdxg6-libffi-3.3/lib -L/nix/store/kpmbp2nlwzf6cdgq37phlf5kfdz8dbsv-gettext-0.20.1/lib -L/nix/store/6j9v0jcx2pdins58ask9drg66g3ih0dm-glib-2.62.6/lib -L/nix/store/ipcp5xyxmmzdz5z7q3x574si2j7j7py2-bzip2-1.0.6.0.1/lib -L/nix/store/i3h1q2qpawskwiq4slr6fcs682qilnx6-libpng-apng-1.6.37/lib -L/nix/store/02rs7pbcc06pxzf0fn8d1va871p11pkp-freetype-2.10.1/lib -L/nix/store/71v85g151amsy5n8lyd6ifz3vc58cw42-fontconfig-2.12.6-lib/lib -L/nix/store/5plfk3s66fmfwg1nz0f9n4qkai3fvjj9-expat-2.2.8/lib -L/nix/store/kj93f118rkph69jnq0f7p37a2kvm1lnb-pixman-0.38.4/lib -L/nix/store/zymrgrmjlng0k4i3iimfsf7ff0v9031n-libXau-1.0.9/lib -L/nix/store/6vq8wp4576hbdfgb44zvmmrykr0w2frl-libXext-1.3.4/lib -L/nix/store/6wffq43p7ygy6rpdcn4hj5mm33077d3n-libxcb-1.13.1/lib -L/nix/store/7563czahvq56fq3a486w2x2vr9r63j1g-libX11-1.6.8/lib -L/nix/store/ivswcs2vby9qwjkqakmvgc5d7xvwzvsk-libXrender-0.9.10/lib -L/nix/store/w7b15ysa0wj5bdz603j0wpswi95vv5np-xcb-util-0.4.0/lib -L/nix/store/r5qgnl2c62lqfdcl5k7h800id09gbx1s-libGL-1.2.0/lib -L/nix/store/hrx2rjnlg54aq2qmkxli5vhpx7hv84ln-libglvnd-1.2.0/lib -L/nix/store/mxbnwpvybajzmb8gfnwgx1l2whi1zs8q-cairo-1.16.0/lib -L/nix/store/00k421jja9ydjqmv8kxd4i2gz8kqkmzp-graphite2-1.3.13/lib -L/nix/store/klm9hqw401x1rhhlfgkmjfaglwxmm784-harfbuzz-2.6.4/lib -L/nix/store/n2baq012wy4wz2wgp9zh5mbfs188cisd-libXft-2.3.3/lib -L/nix/store/flvlzs0z0fnc1zsnr9241biz7xwlmpc4-pango-1.44.7/lib -L/nix/store/qqlqsvnv9wgy27kn3rml3kmwcx5276fa-libjpeg-turbo-2.0.3/lib -L/nix/store/jj7dqm9m5cav4gqmwqpkf1z66g0ipwv6-xz-5.2.4/lib -L/nix/store/29blaaqpggzx0ypka5w0vg5yp7gmdyb5-libtiff-4.1.0/lib -L/nix/store/zc66pg8gzxx7i5s7jc4cr3nkyx8vsnk2-gdk-pixbuf-2.40.0/lib -L/nix/store/z3pjmsmk60wg3bklnndra12g7lgq3fik-atk-2.34.1/lib -L/nix/store/dblfpplb691ak9cx2nckzl8w2yncw5n7-libXrandr-1.5.2/lib -L/nix/store/s1rmmz59zfw5ag5pxphp9bvw2l7nmr84-libXfixes-5.0.3/lib -L/nix/store/vj2nf90f8fpazr28dcvja0bdqgfrmdjk-libXcomposite-0.4.5/lib -L/nix/store/5zdq8wgpmbh3ykqg2d7iyizw0s3xvn9y-libXi-1.7.10/lib -L/nix/store/l1q8vn3dsb3v6hqchdsnb90j7bhi8c3n-libXcursor-1.2.0/lib -L/nix/store/4hy92mxpkqcjpwjlfvd69cgvpgy2klim-libXinerama-1.1.4/lib -L/nix/store/447im4mh8gmw85dkrvz3facg1jsbn6c7-gmp-6.2.0/lib -L/nix/store/0rxcijs07fy1vbnq3axysc1ygvha6rh8-cups-2.3.3-lib/lib -L/nix/store/1p3invbqmnhs6078w4jrl9fi4wwzl7lm-gtk+-2.24.32/lib -L/nix/store/danv012gh0aakh8xnk2b35vahklz72mk-gcc-9.2.0-lib/lib -lXi -lX11 -lglib-2.0 -lgtk-x11-2.0 -lgdk-x11-2.0 -lc -lXext -lpango-1.0 -latk-1.0 -lgdk_pixbuf-2.0 -lcairo -lgcc_s'\'''${NIX_LDFLAGS:+' '}$NIX_LDFLAGS
export LCL_PLATFORM=''\''gtk2'\'''${LCL_PLATFORM:+' '}$LCL_PLATFORM
exec -a "$0" "/nix/store/nr1wrkl9mh329w4hbi2ajmqfl09jxllp-lazarus-1.8.4/bin/.startlazarus-wrapped"  "$@"

[nix-shell:~]$ startlazarus
# Confirm all the setup stuff
# Try building the default project
```
![grafik](https://user-images.githubusercontent.com/23431373/93003000-42c05d00-f53b-11ea-98a3-371f838a689b.png)
