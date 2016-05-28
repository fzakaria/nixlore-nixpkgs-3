From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent cannot open library libQt5Widgets.so.5
Date: Sat, 28 May 2016 20:51:59 +0000
Message-ID: <15556.c222329116@nixpkgs.nixlore.dev>
In-Reply-To: <15556@nixpkgs.nixlore.dev>
References: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556#issuecomment-222329116
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that's when I'm building interactively with nix-shell. the actual distibuted binaries have a rpath with something like "/tmp/nix-build-qbittorrent-3.3.4.drv-0/tmp.doBBpoVYn4/". Still dangerous I suppose. Also, it only shows up on the actually distributed qbittorrent from after the breaking commit, probably because before that nix would clean it up due to not being used. The equivalent line from just before that commit, showing the linking to the tmp folder:

`LIBS          = $(SUBLIBS) -L/nix/store/hlk7gp0hwv2skjx7qlkzn1mdmjw8zdv6-mesa-noglu-11.1.3/lib -L/nix/store/vj8ln361w7wlsyws3015v9cqrzzwjykw-boost-1.60.0/lib -L/nix/store/r96cr60vj9vrxwv1fjwi9d8rh4243s9l-zlib-1.2.8/lib -lz -L/nix/store/xxbgysj47pzhxi0m7bqciz2dlh0h77nn-libtorrent-rasterbar-1.0.9/lib -ltorrent-rasterbar -lboost_system -lpthread -L/run/user/1000/tmp.dis4NqyfOq/lib -lQt5Widgets -lQt5Gui -lQt5DBus -lQt5Xml -lQt5Concurrent -lQt5Network -lQt5Core -lGL`
