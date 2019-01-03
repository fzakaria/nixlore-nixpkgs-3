From: "pftbest" <pftbest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dconf-0.30.1.drv fails to build with linker error on macOS
Date: Thu, 03 Jan 2019 12:51:31 +0000
Message-ID: <53307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53307
X-GitHub-Login: pftbest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
duplicate symbol _gvdb_table_new in:
    tests/libdconf-mock.a(dconf-mock-gvdb.c.o)
    gvdb/libgvdb.a(gvdb-reader.c.o)
duplicate symbol _gvdb_table_list in:
    tests/libdconf-mock.a(dconf-mock-gvdb.c.o)
    gvdb/libgvdb.a(gvdb-reader.c.o)

...

ld: 8 duplicate symbols for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
```

[Full log](https://github.com/NixOS/nixpkgs/files/2723714/dconf.txt)


### Steps to reproduce

```
% nix-shell -p meld
```

## Technical details
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(vadzim): `""`
 - channels(root): `"nixpkgs-19.03pre164964.b0f40b78513"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53307
