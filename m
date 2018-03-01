From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: fix build
Date: Thu, 01 Mar 2018 17:39:02 +0000
Message-ID: <36166.c369670020@nixpkgs.nixlore.dev>
In-Reply-To: <36166@nixpkgs.nixlore.dev>
References: <36166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36166#issuecomment-369670020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36166&attempt_id=1dd657bf-deb3-4e9d-bb61-afaa2e62ff53)

Partial log (click to expand)
```
   Window w, xid;
          ^
shooter.c:124:12: warning: variable 'disp' set but not used [-Wunused-but-set-variable]
   Display *disp;
            ^~~~
/nix/store/7b94zsymp6g5rzp2pgwhpkw0idjg52x5-bash-4.4-p12/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -Wall   -o doc-shooter shadow.o shooter.o widgets.o ../../gdk/libgdk-x11-2.0.la ../../gtk/libgtk-x11-2.0.la -L/nix/store/358xj5291pj3a3iz291zdpmknka6a9c5-glib-2.52.3/lib -L/nix/store/fyinjsbpbgycz2yfc12r0p7lcy4n5k2n-cairo-1.14.10/lib -L/nix/store/vrh63sv0z01dm4v9v4zzpa21fjlgi2cj-fontconfig-2.12.1-lib/lib -L/nix/store/7zs4c9p1y1ssiqqfhkipwa9yz871nw16-freetype-2.7.1/lib -L/nix/store/hnsyrri354id0g2ncdx0dv1caragvqpp-libX11-1.6.5/lib -L/nix/store/6rnxhanc63rln5kj2qhdnkafgg7zycwk-libXdamage-1.1.4/lib -L/nix/store/3pgbjrv2swla0xh3nsjylb3sr17mqa5h-libXfixes-5.0.2/lib -L/nix/store/wpbxdf9c3j1ydryahdhg60f1r7wmgysy-pango-1.40.12/lib -L/nix/store/y8fzbmwfpd0iiws5y5kddi2a9872vmgp-gdk-pixbuf-2.36.7/lib -L/nix/store/ybwgpq6mnngriw48z5ais16h7wizrxlb-atk-2.22.0/lib -L/nix/store/689hgprlzjq71ynij13xvdksrphgsfrk-libXcomposite-0.4.4/lib -lpangocairo-1.0 -lX11 -lXcomposite -lXdamage -lXfixes -latk-1.0 -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lpangoft2-1.0 -lpango-1.0 -lgobject-2.0 -lglib-2.0 -lfontconfig -lfreetype -lm -L/nix/store/358xj5291pj3a3iz291zdpmknka6a9c5-glib-2.52.3/lib -L/nix/store/fyinjsbpbgycz2yfc12r0p7lcy4n5k2n-cairo-1.14.10/lib -L/nix/store/mvyddl4bwsn4h99icfvj4z6nv23qpg38-libXext-1.3.3/lib -L/nix/store/vrh63sv0z01dm4v9v4zzpa21fjlgi2cj-fontconfig-2.12.1-lib/lib -L/nix/store/7zs4c9p1y1ssiqqfhkipwa9yz871nw16-freetype-2.7.1/lib -L/nix/store/w12941gypyx9b67yr4b7770ha6qkjxfd-libXrender-0.9.10/lib -L/nix/store/hnsyrri354id0g2ncdx0dv1caragvqpp-libX11-1.6.5/lib -L/nix/store/6rnxhanc63rln5kj2qhdnkafgg7zycwk-libXdamage-1.1.4/lib -L/nix/store/3pgbjrv2swla0xh3nsjylb3sr17mqa5h-libXfixes-5.0.2/lib -L/nix/store/wpbxdf9c3j1ydryahdhg60f1r7wmgysy-pango-1.40.12/lib -L/nix/store/y8fzbmwfpd0iiws5y5kddi2a9872vmgp-gdk-pixbuf-2.36.7/lib -L/nix/store/rpavi9sf9h7vsz68hvm35zn3bhrj7yqi-libXrandr-1.5.1/lib -L/nix/store/689hgprlzjq71ynij13xvdksrphgsfrk-libXcomposite-0.4.4/lib -L/nix/store/ajzwggkgcsihgijdhyfvpjd8mvaiid0p-libXi-1.7.9/lib -L/nix/store/n0ljr86m186v0zvk78yhn9jc6nng4bs4-libXcursor-1.1.15/lib -L/nix/store/prkdyzh8vhm1v5snphrqsr6rxq960za7-libXinerama-1.1.3/lib -lpangocairo-1.0 -lpango-1.0 -lgio-2.0 -lfontconfig -lfreetype -lXrender -lXinerama -lXi -lXrandr -lXcursor -lXcomposite -lXdamage -lXfixes -lgdk_pixbuf-2.0 -lgobject-2.0 -lglib-2.0 -lcairo -lX11 -lXext -lm -lm
building of '/nix/store/8w3iqd8jvrzfw0kkxiyk4flrwxj2wizf-gtk+-2.24.31.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/9dh9cpr45yi4z25ddk5p2718ppb6dzk8-wxGTK-2.8.12.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/887rg65i6qdyw1ymyyhlnhmlhbx9wklb-pgadmin3-1.22.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/887rg65i6qdyw1ymyyhlnhmlhbx9wklb-pgadmin3-1.22.2.drv' failed
```
