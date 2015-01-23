From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: add missing libs and clean up
Date: Fri, 23 Jan 2015 11:56:22 +0000
Message-ID: <5907.c71183786@nixpkgs.nixlore.dev>
In-Reply-To: <5907@nixpkgs.nixlore.dev>
References: <5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5907#issuecomment-71183786
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this:
```
raco setup: --- summary of errors ---
raco setup: error: during building docs for <pkgs>/gui-doc/mrlib/scribblings/mrlib.scrbl
raco setup:   query-rows: attempt to write a readonly database
raco setup:     context...:
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:387:0: handle-status*
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:347:8
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:170:4: step method in connection%
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:158:8: loop
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:61:4: query1 method in connection%
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/db/private/generic/functions.rkt:165:0: query-rows8
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/setup/doc-db.rkt:94:3: temp60
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/setup/doc-db.rkt:498:2: loop
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/collects/setup/doc-db.rkt:89:0: doc-db-key->path22
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/pkgs/racket-index/setup/xref.rkt:120:6: try
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/pkgs/racket-index/setup/xref.rkt:116:2
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/xref.rkt:65:19: send-arg73
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/base-render.rkt:1114:28
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/base-render.rkt:1114:28
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/core.rkt:24:0: resolve-get/where
raco setup:      /nix/store/yg2nxj1xkcrq3b87xi05172gmnjzpqhz-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/core.rkt:73:0: resolve-search...
raco setup:   
raco setup:   
make[1]: *** [install-3m] Error 1
make[1]: Leaving directory `/tmp/nix-build-racket-6.1.1.drv-0/racket-6.1.1/src/build'
make: *** [install] Error 2
builder for ‘/nix/store/40ijlbpzlflmvhcs6jfv47c3b3qypr9z-racket-6.1.1.drv’ failed with exit code 2
error: build of ‘/nix/store/40ijlbpzlflmvhcs6jfv47c3b3qypr9z-racket-6.1.1.drv’ failed
```
