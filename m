From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent cannot open library libQt5Widgets.so.5
Date: Sat, 28 May 2016 13:25:28 +0000
Message-ID: <15556.c222308484@nixpkgs.nixlore.dev>
In-Reply-To: <15556@nixpkgs.nixlore.dev>
References: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556#issuecomment-222308484
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really familiar with dynamic loading, but I couldn't find any evidence of it being done for qbitorrent. And grepping for Qt5Widgets gives me the following line, which I think indicates it's dynamic linking to qt as normal

`../qbittorrent-3.3.4/src/Makefile:LIBS          = $(SUBLIBS) -L/nix/store/1nsz8wspax9363pmvvb4xjbcp5m7qg9g-mesa-noglu-11.1.3/lib -L/nix/store/d0j2nwz8sy89sh79i8wfvfcfnnfshvzi-boost-1.60.0/lib -L/nix/store/ks485pqry62dwddlqlbafhvjzpwzv1gv-zlib-1.2.8/lib -lz -L/nix/store/aw1mj6hvhna2nvxxgm1b23a4wq429z2k-libtorrent-rasterbar-1.0.9/lib -ltorrent-rasterbar -lboost_system -lpthread -L/run/user/1000/tmp.H5vmLWA7lN/lib -lQt5Widgets -lQt5Gui -lQt5DBus -lQt5Xml -lQt5Concurrent -lQt5Network -lQt5Core -lGL`
