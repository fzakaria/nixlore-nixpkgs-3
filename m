From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 6.4.6 -> 6.6.4
Date: Wed, 18 Mar 2020 03:01:03 +0000
Message-ID: <82690.c600400102@nixpkgs.nixlore.dev>
In-Reply-To: <82690@nixpkgs.nixlore.dev>
References: <82690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82690#issuecomment-600400102
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` output:

```
1 package marked as broken and skipped:
bareos

1 package failed to build:
sortmerna

11 package built:
blockbook ceph ceph-client haskellPackages.corenlp-parser haskellPackages.rocksdb-haskell haskellPackages.rocksdb-query libceph rocksdb rocksdb_lite sambaFull zeek
```

`sortmerna` fails with:

```
-- Configuring done
CMake Error at src/sortmerna/CMakeLists.txt:78 (add_executable):
  Target "sortmerna" links to target "snappy::snappy" but the target was not
  found.  Perhaps a find_package() call is missing for an IMPORTED target, or
  an ALIAS target is missing?


CMake Error at src/sortmerna/CMakeLists.txt:78 (add_executable):
  Target "sortmerna" links to target "lz4::lz4" but the target was not found.
  Perhaps a find_package() call is missing for an IMPORTED target, or an
  ALIAS target is missing?


CMake Error at src/sortmerna/CMakeLists.txt:78 (add_executable):
  Target "sortmerna" links to target "zstd::zstd" but the target was not
  found.  Perhaps a find_package() call is missing for an IMPORTED target, or
  an ALIAS target is missing?


CMake Error at src/sortmerna/CMakeLists.txt:54 (add_library):
  Target "smr_objs" links to target "snappy::snappy" but the target was not
  found.  Perhaps a find_package() call is missing for an IMPORTED target, or
  an ALIAS target is missing?


CMake Error at src/sortmerna/CMakeLists.txt:54 (add_library):
  Target "smr_objs" links to target "lz4::lz4" but the target was not found.
  Perhaps a find_package() call is missing for an IMPORTED target, or an
  ALIAS target is missing?


CMake Error at src/sortmerna/CMakeLists.txt:54 (add_library):
  Target "smr_objs" links to target "zstd::zstd" but the target was not
  found.  Perhaps a find_package() call is missing for an IMPORTED target, or
  an ALIAS target is missing?
```

That is probably not related to `rocksdb`.
