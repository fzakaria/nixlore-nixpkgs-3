From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.psycopg2 build fails on Darwin
Date: Wed, 02 Dec 2015 00:34:47 +0000
Message-ID: <11394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11394
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
...
clang -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -DPSYCOPG_DEFAULT_PYDATETIME=1 -DPSYCOPG_VERSION="2.5.4 (dt dec pq3 ext)" -DPSYCOPG_EXTENSIONS=1 -DPSYCOPG_NEW_BOOLEAN=1 -DHAVE_PQFREEMEM=1 -DPG_VERSION_HEX=0x090405 -DPSYCOPG_EXTENSIONS=1 -DPSYCOPG_NEW_BOOLEAN=1 -DHAVE_PQFREEMEM=1 -I/nix/store/ja6r5fd540kgz4qm7q2lrs0v379msbdx-python-2.7.10/include/python2.7 -I. -I/nix/store/wlva88arppr01gbgsc970kv5f0c22vv9-postgresql-9.4.5/include -I/nix/store/wlva88arppr01gbgsc970kv5f0c22vv9-postgresql-9.4.5/include/server -c psycopg/microprotocols_proto.c -o build/temp.macosx-10.7-x86_64-2.7/psycopg/microprotocols_proto.o
In file included from psycopg/microprotocols_proto.c:27:
In file included from ./psycopg/psycopg.h:33:
./psycopg/config.h:71:13: warning: unused function 'Dprintf' [-Wunused-function]
static void Dprintf(const char *fmt, ...) {}
            ^
1 warning generated.
clang -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -DPSYCOPG_DEFAULT_PYDATETIME=1 -DPSYCOPG_VERSION="2.5.4 (dt dec pq3 ext)" -DPSYCOPG_EXTENSIONS=1 -DPSYCOPG_NEW_BOOLEAN=1 -DHAVE_PQFREEMEM=1 -DPG_VERSION_HEX=0x090405 -DPSYCOPG_EXTENSIONS=1 -DPSYCOPG_NEW_BOOLEAN=1 -DHAVE_PQFREEMEM=1 -I/nix/store/ja6r5fd540kgz4qm7q2lrs0v379msbdx-python-2.7.10/include/python2.7 -I. -I/nix/store/wlva88arppr01gbgsc970kv5f0c22vv9-postgresql-9.4.5/include -I/nix/store/wlva88arppr01gbgsc970kv5f0c22vv9-postgresql-9.4.5/include/server -c psycopg/typecast.c -o build/temp.macosx-10.7-x86_64-2.7/psycopg/typecast.o
clang -bundle -undefined dynamic_lookup build/temp.macosx-10.7-x86_64-2.7/psycopg/psycopgmodule.o build/temp.macosx-10.7-x86_64-2.7/psycopg/green.o build/temp.macosx-10.7-x86_64-2.7/psycopg/pqpath.o build/temp.macosx-10.7-x86_64-2.7/psycopg/utils.o build/temp.macosx-10.7-x86_64-2.7/psycopg/bytes_format.o build/temp.macosx-10.7-x86_64-2.7/psycopg/connection_int.o build/temp.macosx-10.7-x86_64-2.7/psycopg/connection_type.o build/temp.macosx-10.7-x86_64-2.7/psycopg/cursor_int.o build/temp.macosx-10.7-x86_64-2.7/psycopg/cursor_type.o build/temp.macosx-10.7-x86_64-2.7/psycopg/diagnostics_type.o build/temp.macosx-10.7-x86_64-2.7/psycopg/error_type.o build/temp.macosx-10.7-x86_64-2.7/psycopg/lobject_int.o build/temp.macosx-10.7-x86_64-2.7/psycopg/lobject_type.o build/temp.macosx-10.7-x86_64-2.7/psycopg/notify_type.o build/temp.macosx-10.7-x86_64-2.7/psycopg/xid_type.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_asis.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_binary.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_datetime.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_list.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_pboolean.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_pdecimal.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_pint.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_pfloat.o build/temp.macosx-10.7-x86_64-2.7/psycopg/adapter_qstring.o build/temp.macosx-10.7-x86_64-2.7/psycopg/microprotocols.o build/temp.macosx-10.7-x86_64-2.7/psycopg/microprotocols_proto.o build/temp.macosx-10.7-x86_64-2.7/psycopg/typecast.o -L/nix/store/ja6r5fd540kgz4qm7q2lrs0v379msbdx-python-2.7.10/lib -L/nix/store/wlva88arppr01gbgsc970kv5f0c22vv9-postgresql-9.4.5/lib -lpq -lssl -lcrypto -o build/lib.macosx-10.7-x86_64-2.7/psycopg2/_psycopg.so
ld: library not found for -lssl
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
```

Not sure why `libssl` is failing only on darwin and don't have time to check right now, but I figured I'd flag it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11394
