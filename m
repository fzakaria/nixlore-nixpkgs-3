From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cairo 1.14.0 breaks racket build
Date: Sat, 29 Nov 2014 07:34:17 +0000
Message-ID: <5173.c64944354@nixpkgs.nixlore.dev>
In-Reply-To: <5173@nixpkgs.nixlore.dev>
References: <5173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5173#issuecomment-64944354
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I chose option 1 (patch cairo) and the build is finally done. It now fails with a new error:
```
...
raco setup: 0 running: <pkgs>/web-server-doc/web-server/scribblings/web-server.scrbl
raco setup: 1 running: <pkgs>/web-server-doc/web-server/scribblings/web-server-internal.scrbl
query-rows: attempt to write a readonly database
  context...:
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:387:0: handle-status*
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:347:8
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:170:4: step method in connection%
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:158:8: loop
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/db/private/sqlite3/connection.rkt:61:4: query1 method in connection%
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/db/private/generic/functions.rkt:165:0: query-rows8
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/setup/doc-db.rkt:94:3: temp60
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/setup/doc-db.rkt:498:2: loop
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/collects/setup/doc-db.rkt:89:0: doc-db-key->path22
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/pkgs/racket-index/setup/xref.rkt:120:6: try
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/pkgs/racket-index/setup/xref.rkt:116:2
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/xref.rkt:65:19: send-arg73
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/base-render.rkt:1114:28
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/base-render.rkt:1114:28
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/core.rkt:24:0: resolve-get/where
   /nix/store/x5mfhva0mp0q0igsx92p8j16ql6cj4cq-racket-6.1.1/share/racket/pkgs/scribble-lib/scribble/core.rkt:69:0: resolve-get/tentative...
...
```
Progress!

I've opened a PR for the cairo bug anyway. Not sure if it should be used yet, but maybe someone else wants to try it out.
