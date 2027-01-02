From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixVersions.nix_2_34: drop
Date: Sat, 02 Jan 2027 13:17:42 +0000
Message-ID: <609506.c8307728385@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506#issuecomment-8307728385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102131742.JqJ-XdxTBkNyc9giVOQENc8wP8NKdKI7mQ06-8w7cv4@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609506`
Commit: `2d6f141b8d60439ee346b0021bdd2b4eaeb1dc23`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- nix-scheduler-hook

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- nix-plugins
- nixVersions.nix_2_34

  ✅ 13 packages built:

- attic-server
- attic-client
- haskellPackages.cachix
- cachix
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- devenv
- omnix
- haskellPackages.hercules-ci-cli
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- haskellPackages.hercules-ci-agent
- hci
- hercules-ci-agent

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- nix-scheduler-hook

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- nix-plugins
- nixVersions.nix_2_34

  ✅ 13 packages built:

- attic-server
- attic-client
- cachix
- devenv
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cli
- hercules-ci-agent
- omnix
- hci
- tests.haskell.cabalSdist.hercules-ci-cnix-store

---
### `aarch64-darwin`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- nix-plugins
- nixVersions.nix_2_34

  ❌ 12 packages failed to build:

- attic-client
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-expr
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- haskellPackages.cachix
- cachix
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-cli
- omnix
- hci
- hercules-ci-agent
- devenv

  ✅ 1 package built:

- attic-server

---
### `aarch64-darwin` root cause

All 12 failed packages depend on `mimalloc-3.7.3`, which fails to compile:

  `mimalloc-3.7.3` build log (excerpt)
```
FAILED: [code=1] CMakeFiles/mimalloc.dir/src/static.c.o 
/nix/store/xr7kk6m6rcr8fk9fdmrfvx6yh7ak8pyy-clang-wrapper-23.1.7/bin/clang -DMI_BUILD_RELEASE -DMI_CMAKE_BUILD_TYPE=release -DMI_GUARDED=0 -DMI_HAS_EXECINFOH=1 -DMI_HAS_UNISTDH=1 -DMI_MALLOC_OVERRIDE -DMI_OSX_INTERPOSE=1 -DMI_OSX_ZONE=1 -DMI_PROFILE=1 -DMI_SECURE=0 -DMI_SHARED_LIB -DMI_SHARED_LIB_EXPORT -DMI_STATS=1 -DNDEBUG=1 -Dmimalloc_EXPORTS -I/private/var/tb/4/scratch/ec46be0875a73da7/build/source/include -O3 -DNDEBUG -std=gnu11 -arch arm64 -isysroot /nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -fPIC -Wall -Wextra -Wno-unknown-pragmas -fvisibility=hidden -Wstrict-prototypes -mno-outline -ftls-model=initial-exec -fno-builtin-malloc -MD -MT CMakeFiles/mimalloc.dir/src/static.c.o -MF CMakeFiles/mimalloc.dir/src/static.c.o.d -o CMakeFiles/mimalloc.dir/src/static.c.o -c /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/static.c
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/static.c:59:
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc.c:22:
/private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc-override.c:147:21: error: 'malloc_type_malloc' is unavailable: not available on macOS
  147 |     MI_INTERPOSE_MI(malloc_type_malloc),
      |                     ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/malloc/_malloc_type.h:57:33: note: 'malloc_type_malloc' has been explicitly marked unavailable here
   57 | _MALLOC_TYPE_AVAILABILITY void *malloc_type_malloc(size_t size, malloc_type_id_t type_id) __result_use_check __alloc_size(1);
      |                                 ^
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/static.c:59:
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc.c:22:
/private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc-override.c:148:21: error: 'malloc_type_calloc' is unavailable: not available on macOS
  148 |     MI_INTERPOSE_MI(malloc_type_calloc),
      |                     ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/malloc/_malloc_type.h:58:33: note: 'malloc_type_calloc' has been explicitly marked unavailable here
   58 | _MALLOC_TYPE_AVAILABILITY void *malloc_type_calloc(size_t count, size_t size, malloc_type_id_t type_id) __result_use_check __alloc_size(1,2);
      |                                 ^
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/static.c:59:
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc.c:22:
/private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc-override.c:149:21: error: 'malloc_type_realloc' is unavailable: not available on macOS
  149 |     MI_INTERPOSE_MI(malloc_type_realloc),
      |                     ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/malloc/_malloc_type.h:60:33: note: 'malloc_type_realloc' has been explicitly marked unavailable here
   60 | _MALLOC_TYPE_AVAILABILITY void *malloc_type_realloc(void * __unsafe_indexable ptr, size_t size, malloc_type_id_t type_id) __result_use_check __alloc_size(2);
      |                                 ^
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/static.c:59:
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc.c:22:
/private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc-override.c:150:21: error: 'malloc_type_valloc' is unavailable: not available on macOS
  150 |     MI_INTERPOSE_MI(malloc_type_valloc),
      |                     ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/malloc/_malloc_type.h:61:33: note: 'malloc_type_valloc' has been explicitly marked unavailable here
   61 | _MALLOC_TYPE_AVAILABILITY void *malloc_type_valloc(size_t size, malloc_type_id_t type_id) __result_use_check __alloc_size(1);
      |                                 ^
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/static.c:59:
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc.c:22:
/private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc-override.c:151:21: error: 'malloc_type_aligned_alloc' is unavailable: not available on macOS
  151 |     MI_INTERPOSE_MI(malloc_type_aligned_alloc),
      |                     ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/malloc/_malloc_type.h:62:33: note: 'malloc_type_aligned_alloc' has been explicitly marked unavailable here
   62 | _MALLOC_TYPE_AVAILABILITY void *malloc_type_aligned_alloc(size_t alignment, size_t size, malloc_type_id_t type_id) __result_use_check __alloc_size(2);
      |                                 ^
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/static.c:59:
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc.c:22:
/private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc-override.c:152:21: error: 'malloc_type_posix_memalign' is unavailable: not available on macOS
  152 |     MI_INTERPOSE_MI(malloc_type_posix_memalign),
      |                     ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/malloc/_malloc_type.h:64:33: note: 'malloc_type_posix_memalign' has been explicitly marked unavailable here
   64 | _MALLOC_TYPE_AVAILABILITY int   malloc_type_posix_memalign(void * __unsafe_indexable *memptr, size_t alignment, size_t size, malloc_type_id_t type_id) /*__alloc_size(3)*/;
      |                                 ^
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/static.c:59:
In file included from /private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc.c:22:
/private/var/tb/4/scratch/ec46be0875a73da7/build/source/src/alloc/alloc-override.c:153:21: error: 'malloc_type_free' is unavailable: not available on macOS
  153 |     MI_INTERPOSE_MI(malloc_type_free),
      |                     ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/malloc/_malloc_type.h:59:33: note: 'malloc_type_free' has been explicitly marked unavailable here
   59 | _MALLOC_TYPE_AVAILABILITY void  malloc_type_free(void * __unsafe_indexable ptr, malloc_type_id_t type_id);
      |                                 ^
7 errors generated.
```
Fix: https://github.com/NixOS/nixpkgs/pull/610631
