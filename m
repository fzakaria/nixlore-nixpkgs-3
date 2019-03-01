From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qtwebview to 5.11 and 5.12 packages
Date: Fri, 01 Mar 2019 18:11:11 +0000
Message-ID: <56577.c468757672@nixpkgs.nixlore.dev>
In-Reply-To: <56577@nixpkgs.nixlore.dev>
References: <56577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56577#issuecomment-468757672
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it also doesn't come up in the module's dependencies on Linux:

```
ldd /nix/store/b7244r5nyqf2pyg5m0dppc3sjy19v2hn-qtwebview-5.12.0/lib/libQt5WebView.so.5.12.0
        linux-vdso.so.1 (0x00007fff04d5e000)
        /usr/lib/x86_64-linux-gnu/libgtk3-nocsd.so.0 (0x00007f398b74b000)
        libQt5Gui.so.5 => /nix/store/b7244r5nyqf2pyg5m0dppc3sjy19v2hn-qtwebview-5.12.0/lib/../../s9nn8acnl8lpi01259yfjy2h5xvkin0c-qtbase-5.12.0/lib/libQt5Gui.so.5 (0x00007f398af8d000)
        libQt5Core.so.5 => /nix/store/b7244r5nyqf2pyg5m0dppc3sjy19v2hn-qtwebview-5.12.0/lib/../../s9nn8acnl8lpi01259yfjy2h5xvkin0c-qtbase-5.12.0/lib/libQt5Core.so.5 (0x00007f398a83c000)
        libpthread.so.0 => /nix/store/0fv2lnbr02qzh3l387rvd6vl8443mpq7-glibc-2.27/lib/libpthread.so.0 (0x00007f398a61d000)
        libQt5Quick.so.5 => /nix/store/737cdjwaj2ppx8n8ahlihh4sbbjlj6qy-qtdeclarative-5.12.0/lib/libQt5Quick.so.5 (0x00007f3989f6f000)
        libQt5Qml.so.5 => /nix/store/737cdjwaj2ppx8n8ahlihh4sbbjlj6qy-qtdeclarative-5.12.0/lib/libQt5Qml.so.5 (0x00007f39898cd000)
        libQt5Network.so.5 => /nix/store/b7244r5nyqf2pyg5m0dppc3sjy19v2hn-qtwebview-5.12.0/lib/../../s9nn8acnl8lpi01259yfjy2h5xvkin0c-qtbase-5.12.0/lib/libQt5Network.so.5 (0x00007f398952c000)
        libGL.so.1 => /nix/store/kj3qygsm3ay239gm23fs0wf0iqd9dqmc-libGL-1.0.0/lib/libGL.so.1 (0x00007f398929b000)
        libstdc++.so.6 => /nix/store/8c8wkbivmbn5cg2x0j5cr3vwfgdrxd88-gcc-7.4.0-lib/lib/libstdc++.so.6 (0x00007f3988f13000)
        libm.so.6 => /nix/store/0fv2lnbr02qzh3l387rvd6vl8443mpq7-glibc-2.27/lib/libm.so.6 (0x00007f3988b7e000)
        libgcc_s.so.1 => /nix/store/0fv2lnbr02qzh3l387rvd6vl8443mpq7-glibc-2.27/lib/libgcc_s.so.1 (0x00007f3988968000)
        libc.so.6 => /nix/store/0fv2lnbr02qzh3l387rvd6vl8443mpq7-glibc-2.27/lib/libc.so.6 (0x00007f39885b4000)
        libdl.so.2 => /nix/store/0fv2lnbr02qzh3l387rvd6vl8443mpq7-glibc-2.27/lib/libdl.so.2 (0x00007f39883b0000)
        libpng16.so.16 => /nix/store/favrxykk9bj0244rzsgdg5ycgf3wkbvk-libpng-apng-1.6.35/lib/libpng16.so.16 (0x00007f3988179000)
        libharfbuzz.so.0 => /nix/store/ywkg9333f64zcigp7hwc4dgkqs2blf74-harfbuzz-2.3.0/lib/libharfbuzz.so.0 (0x00007f3987e70000)
        libz.so.1 => /nix/store/w93d0agbvjgvixvgzx7dyn0g7rjg8yk8-zlib-1.2.11/lib/libz.so.1 (0x00007f3987c54000)
        libicui18n.so.59 => /nix/store/zx89klpfhcansgb9xjpi3nd14kbjh2wy-icu4c-59.1/lib/libicui18n.so.59 (0x00007f39877cf000)
        libicuuc.so.59 => /nix/store/zx89klpfhcansgb9xjpi3nd14kbjh2wy-icu4c-59.1/lib/libicuuc.so.59 (0x00007f398741b000)
        libicudata.so.59 => /nix/store/zx89klpfhcansgb9xjpi3nd14kbjh2wy-icu4c-59.1/lib/libicudata.so.59 (0x00007f3985908000)
        libpcre2-16.so.0 => /nix/store/z6yc6gz2sc18xwb9vrs0hkfsibm87b4l-pcre2-10.32/lib/libpcre2-16.so.0 (0x00007f398568d000)
        libgthread-2.0.so.0 => /nix/store/0vwqri2n4hdlg3j2d6vic8iiylah675a-glib-2.58.2/lib/libgthread-2.0.so.0 (0x00007f398548b000)
        libglib-2.0.so.0 => /nix/store/0vwqri2n4hdlg3j2d6vic8iiylah675a-glib-2.58.2/lib/libglib-2.0.so.0 (0x00007f398514c000)
        /nix/store/0fv2lnbr02qzh3l387rvd6vl8443mpq7-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f398bb69000)
        librt.so.1 => /nix/store/0fv2lnbr02qzh3l387rvd6vl8443mpq7-glibc-2.27/lib/librt.so.1 (0x00007f3984f44000)
        libssl.so.1.0.0 => /nix/store/zxi65ww7bws5lqlxgljq0p2j6pd4waiv-openssl-1.0.2q/lib/libssl.so.1.0.0 (0x00007f3984cd0000)
        libcrypto.so.1.0.0 => /nix/store/zxi65ww7bws5lqlxgljq0p2j6pd4waiv-openssl-1.0.2q/lib/libcrypto.so.1.0.0 (0x00007f3984867000)
        libGLX.so.0 => /nix/store/ph7m7sv0ylxg3hcb2h7q9zk0q1nll478-libglvnd-1.0.0/lib/libGLX.so.0 (0x00007f3984635000)
        libX11.so.6 => /nix/store/z9h0b414mvwlyvrjpwmxbl786bds8bld-libX11-1.6.7/lib/libX11.so.6 (0x00007f39842f4000)
        libXext.so.6 => /nix/store/90csbhkyi03ljwm6jglqwiiawkb9hvhg-libXext-1.3.3/lib/libXext.so.6 (0x00007f39840e1000)
        libGLdispatch.so.0 => /nix/store/ph7m7sv0ylxg3hcb2h7q9zk0q1nll478-libglvnd-1.0.0/lib/libGLdispatch.so.0 (0x00007f3983e2b000)
        libfreetype.so.6 => /nix/store/c0k9wmm2qmplm3zxblqb806lds0s0mnm-freetype-2.9.1/lib/libfreetype.so.6 (0x00007f3983b71000)
        libgraphite2.so.3 => /nix/store/97brqn3cfcfhbw2962nwppr8vsyrrm08-graphite2-1.3.6/lib/libgraphite2.so.3 (0x00007f398393e000)
        libpcre.so.1 => /nix/store/13a5pyzr2ys78nvcxm2axkkmf74mkb06-pcre-8.42/lib/libpcre.so.1 (0x00007f39836cc000)
        libxcb.so.1 => /nix/store/sny7j2spngd12km3mrl65bjk0iay0d3v-libxcb-1.13.1/lib/libxcb.so.1 (0x00007f39834a3000)
        libbz2.so.1 => /nix/store/hbwlz0p01w72f2nlmsxdyfh273bz8c3m-bzip2-1.0.6.0.1/lib/libbz2.so.1 (0x00007f3983293000)
        libXau.so.6 => /nix/store/s338syf4yxqryyfvdzpl9bmb0jx5da5r-libXau-1.0.8/lib/libXau.so.6 (0x00007f398308f000)
        libXdmcp.so.6 => /nix/store/fyib9s0qjyqnfshcgvs32py948fcc1p3-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007f3982e89000)
```
