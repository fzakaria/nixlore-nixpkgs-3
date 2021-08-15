From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mle: 1.4.2 -> 1.4.3
Date: Sun, 15 Aug 2021 22:59:00 +0000
Message-ID: <80131.c899122362@nixpkgs.nixlore.dev>
In-Reply-To: <80131@nixpkgs.nixlore.dev>
References: <80131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80131#issuecomment-899122362
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adsr Doesn't work on darwin:
```sh
$ result/bin/mle
dyld: Library not loaded: libtermbox.1.dylib
  Referenced from: /Users/sikmir/Projects/nixpkgs/result/bin/mle
  Reason: image not found
fish: Job 1, 'result/bin/mle' terminated by signal SIGABRT (Abort)
$ otool -L result/bin/mle
result/bin/mle:
    /nix/store/mg2ar6f1r2nssalsss32lyqifwlhhmzb-pcre-8.44/lib/libpcre.1.dylib (compatibility version 4.0.0, current version 4.12.0)
    libtermbox.1.dylib (compatibility version 0.0.0, current version 0.0.0)
    /nix/store/xw4d23zxcmzr48dfikd63wrjnxabnwjb-lua-5.3.6/lib/liblua.5.3.6.dylib (compatibility version 5.3.6, current version 5.3.6)
    /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
$ tree /nix/store/qljp7sni9dxc5p3fp8ac6mkwi13d1arr-termbox-1.1.4
/nix/store/qljp7sni9dxc5p3fp8ac6mkwi13d1arr-termbox-1.1.4
├── include
│   └── termbox.h
└── lib
    ├── libtermbox.1.0.0.dylib
    ├── libtermbox.1.dylib -> libtermbox.1.0.0.dylib
    ├── libtermbox.a
    └── libtermbox.dylib -> libtermbox.1.0.0.dylib

2 directories, 5 files
```
