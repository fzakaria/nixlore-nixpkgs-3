From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] finalterm: New package
Date: Sun, 13 Jul 2014 20:23:52 +0000
Message-ID: <3263.c48851073@nixpkgs.nixlore.dev>
In-Reply-To: <3263@nixpkgs.nixlore.dev>
References: <3263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3263#issuecomment-48851073
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the linker flags used when cmake links the executable:

```
-L/nix/store/19z0sx209sxqq7kw98x7v4yc69mcib67-gtk+3-3.12.2/lib
-L/nix/store/fh0mm2lk9xhhfhbkhzpwyhf754lcbn6q-glib-2.40.0/lib
-L/nix/store/v8vgvsbcdgyixm159zzgy78p82nfgslv-cairo-1.12.16/lib
-L/nix/store/krfc3k0jv7xz9km15zfrkhdwmphd04q4-libX11-1.6.2/lib
-L/nix/store/8dfh9y90g9kh2nccpa2lv7lk7avcky36-libXext-1.3.2/lib
-L/nix/store/5c606v8gx4rcbca9dx0ya1hspx652ipm-mesa-noglu-10.1.5/lib
-L/nix/store/z4mgw4d8fqybm7ydyc8w7krsjxdv9p4r-libXdamage-1.1.4/lib
-L/nix/store/l7xhphmms4alni6k1imhx96m1s9c238c-libXfixes-5.0.1/lib
-L/nix/store/ikg86wh2yz3hw7fxa17sqv7fcbd128gc-libdrm-2.4.54/lib
-L/nix/store/gdixwvj1gnfcgwripn0skg67vdgx3d3a-pango-1.32.5/lib
-L/nix/store/idypw5a222kmam3633rqgrvc090i5hb5-gdk-pixbuf-2.30.6/lib
-L/nix/store/zjbafg6z9y1rsjd2ls4c1mc3yr7xcjcs-atk-2.12.0/lib
-L/nix/store/1hwms13byc5rw5svbn5dxhwggi4w1b53-libXrandr-1.4.2/lib
-L/nix/store/zygggc1f0xh8lyry5zcn6jq4b7kbzi0v-libXcomposite-0.4.4/lib
-L/nix/store/c8w1d04blxz3fxaqdn1h423c9q3vq3fi-libXi-1.7.2/lib
-L/nix/store/wqfsfi56li85imf5k25qkg40hcq13z12-wayland-1.4.0/lib
-L/nix/store/y4hhm4p4j3afdhnq9l9xqixjk8jkidii-libgee-0.12.0/lib
-L/nix/store/75jbxlchdc6qbcbpzjg41qplqr0jp8qn-clutter-gtk-1.4.4/lib
-L/nix/store/52jnqdnzf60aw0cnb37vrih1y87iqv65-clutter-1.16.2/lib
-L/nix/store/r4ya49i2d7j46w7m6h27c1lhxb3pmyns-cogl-1.16.0/lib
-L/nix/store/fiijcwyb316dvz0q2xv993x9pkmim91s-json-glib-1.0.0/lib
-L/nix/store/w4gn9cjgn33xs71binz642chja1q464h-libmx-1.4.7/lib
-L/nix/store/h31mzikq29bia90sx4l2dxx8g4319s95-keybinder3-0.3.0/lib
-L/nix/store/4blm66jljg4yynf7s5gasp8wj9xrqmzs-libnotify-0.7.6/lib -rdynamic
-lclutter-gtk-1.0
-lmx-1.0
-lclutter-1.0
-lcogl-pango
-lcogl
-lgmodule-2.0
-lwayland-egl
-lwayland-client
-lgbm
-ldrm
-lwayland-server
-lEGL
-lXrandr
-ljson-glib-1.0
-lX11
-lXext
-lXdamage
-lXfixes
-lXcomposite
-lXi
-lkeybinder-3.0
-lgtk-3
-lgdk-3
-lpangocairo-1.0
-lpango-1.0
-latk-1.0
-lcairo-gobject
-lcairo
-lgee-0.8
-lnotify
-lgdk_pixbuf-2.0
-lgio-2.0
-lgobject-2.0
-lglib-2.0
-lm
-lutil
-lnotify
-lgdk_pixbuf-2.0
-lgio-2.0
-lgobject-2.0
-lglib-2.0
-lm
-lutil
-Wl,-rpath,/nix/store/19z0sx209sxqq7kw98x7v4yc69mcib67-gtk+3-3.12.2/lib:/nix/store/fh0mm2lk9xhhfhbkhzpwyhf754lcbn6q-glib-2.40.0/lib:/nix/store/v8vgvsbcdgyixm159zzgy78p82nfgslv-cairo-1.12.16/lib:/nix/store/krfc3k0jv7xz9km15zfrkhdwmphd04q4-libX11-1.6.2/lib:/nix/store/8dfh9y90g9kh2nccpa2lv7lk7avcky36-libXext-1.3.2/lib:/nix/store/5c606v8gx4rcbca9dx0ya1hspx652ipm-mesa-noglu-10.1.5/lib:/nix/store/z4mgw4d8fqybm7ydyc8w7krsjxdv9p4r-libXdamage-1.1.4/lib:/nix/store/l7xhphmms4alni6k1imhx96m1s9c238c-libXfixes-5.0.1/lib:/nix/store/ikg86wh2yz3hw7fxa17sqv7fcbd128gc-libdrm-2.4.54/lib:/nix/store/gdixwvj1gnfcgwripn0skg67vdgx3d3a-pango-1.32.5/lib:/nix/store/idypw5a222kmam3633rqgrvc090i5hb5-gdk-pixbuf-2.30.6/lib:/nix/store/zjbafg6z9y1rsjd2ls4c1mc3yr7xcjcs-atk-2.12.0/lib:/nix/store/1hwms13byc5rw5svbn5dxhwggi4w1b53-libXrandr-1.4.2/lib:/nix/store/zygggc1f0xh8lyry5zcn6jq4b7kbzi0v-libXcomposite-0.4.4/lib:/nix/store/c8w1d04blxz3fxaqdn1h423c9q3vq3fi-libXi-1.7.2/lib:/nix/store/wqfsfi56li85imf5k25qkg40hcq13z12-wayland-1.4.0/lib:/nix/store/y4hhm4p4j3afdhnq9l9xqixjk8jkidii-libgee-0.12.0/lib:/nix/store/75jbxlchdc6qbcbpzjg41qplqr0jp8qn-clutter-gtk-1.4.4/lib:/nix/store/52jnqdnzf60aw0cnb37vrih1y87iqv65-clutter-1.16.2/lib:/nix/store/r4ya49i2d7j46w7m6h27c1lhxb3pmyns-cogl-1.16.0/lib:/nix/store/fiijcwyb316dvz0q2xv993x9pkmim91s-json-glib-1.0.0/lib:/nix/store/w4gn9cjgn33xs71binz642chja1q464h-libmx-1.4.7/lib:/nix/store/h31mzikq29bia90sx4l2dxx8g4319s95-keybinder3-0.3.0/lib:/nix/store/4blm66jljg4yynf7s5gasp8wj9xrqmzs-libnotify-0.7.6/lib
```
