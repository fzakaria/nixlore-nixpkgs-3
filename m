From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent cannot open library libQt5Widgets.so.5
Date: Sat, 28 May 2016 23:24:04 +0000
Message-ID: <15556.c222334263@nixpkgs.nixlore.dev>
In-Reply-To: <15556@nixpkgs.nixlore.dev>
References: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556#issuecomment-222334263
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-L/nix/store/vj8ln361w7wlsyws3015v9cqrzzwjykw-boost-1.60.0/lib  -L/nix/store/r96cr60vj9vrxwv1fjwi9d8rh4243s9l-zlib-1.2.8/lib -lz -L/nix/store/xxbgysj47pzhxi0m7bqciz2dlh0h77nn-libtorrent-rasterbar-1.0.9/lib` comes from conf.pri which comes from conf.pri.in

As for the main problem, seems the problem starts in tmp._/mkspecs/features/qt.prf, lines 72, 90 and 91, and then on line 128 MODULE_LIBS_ADD (containing /run/user/1000/tmp._/lib) gets added to LIBS.

https://github.com/qtproject/qtbase/blob/5.6/mkspecs/features/qt.prf#L72
