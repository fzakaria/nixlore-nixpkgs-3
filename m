From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.5 -> 0.6
Date: Sat, 22 Sep 2018 00:45:55 +0000
Message-ID: <47156.c423704385@nixpkgs.nixlore.dev>
In-Reply-To: <47156@nixpkgs.nixlore.dev>
References: <47156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47156#issuecomment-423704385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47156&attempt_id=983e4db9-b0d9-46db-8022-a0c398f3205d)

Attempted: luaPackages.luadbi

Partial log (click to expand)
```
install -D dbd/mysql.so /nix/store/kyd2hvqnxhfgiay6vi68rsq9pppsyvms-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/mysql.so
clang build/dbd_common.o build/dbd_postgresql_main.o build/dbd_postgresql_connection.o build/dbd_postgresql_statement.o -o dbd/postgresql.so -I/nix/store/9mbpcss9vablrmzsz8k0fy696bxbdc2v-lua-5.2.3/include -g -pedantic -Wall -O2 -bundle -undefined dynamic_lookup -all_load -fPIC -DPIC -std=c99  -I. -bundle -undefined dynamic_lookup -all_load  -I/usr/include/postgresql -lpq
install -D dbd/postgresql.so /nix/store/kyd2hvqnxhfgiay6vi68rsq9pppsyvms-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/postgresql.so
clang build/dbd_common.o build/dbd_sqlite3_main.o build/dbd_sqlite3_connection.o build/dbd_sqlite3_statement.o -o dbd/sqlite3.so -I/nix/store/9mbpcss9vablrmzsz8k0fy696bxbdc2v-lua-5.2.3/include -g -pedantic -Wall -O2 -bundle -undefined dynamic_lookup -all_load -fPIC -DPIC -std=c99  -I. -bundle -undefined dynamic_lookup -all_load  -I/usr/include -lsqlite3
install -D dbd/sqlite3.so /nix/store/kyd2hvqnxhfgiay6vi68rsq9pppsyvms-lua5.2-luadbi-0.6/lib/lua/5.2/dbd/sqlite3.so
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kyd2hvqnxhfgiay6vi68rsq9pppsyvms-lua5.2-luadbi-0.6/lib
patching script interpreter paths in /nix/store/kyd2hvqnxhfgiay6vi68rsq9pppsyvms-lua5.2-luadbi-0.6
/nix/store/kyd2hvqnxhfgiay6vi68rsq9pppsyvms-lua5.2-luadbi-0.6
```
