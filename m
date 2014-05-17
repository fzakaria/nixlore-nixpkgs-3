From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mktorrent won't build on Darwin
Date: Sat, 17 May 2014 07:56:22 +0000
Message-ID: <2676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2676
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
installing `mktorrent-1.0'
these derivations will be built:
  /nix/store/jfz8bqk06zlidl0y3h21g64wkbbixrl8-mktorrent-1.0.drv
building path(s) `/nix/store/kv2d2j04m27q8qrfyib65xzb12pkh8w1-mktorrent-1.0'
[pbuilding /nix/store/kv2d2j04m27q8qrfyib65xzb12pkh8w1-mktorrent-1.0
[punpacking sources
[3punpacking source archive /nix/store/sdzaal0gj8l5ld6b5w28q2i3xmlj756g-mktorrent-1.0.tar.gz
[qsource root is mktorrent-1.0
[q[ppatching sources
[q[pconfiguring
no configure script, doing nothing
[q[pbuilding
make flags: SHELL=/nix/store/85h1r887x7raf97l1invbm9zg1c1sfxr-bash-4.2-p45/bin/sh CFLAGS=-lgcc_s USE_PTHREADS=1 USE_OPENSSL=1 USE_LONG_OPTIONS=1   
[pbuilding prefix
[3s[acc -lgcc_s -DUSE_PTHREADS -DUSE_OPENSSL -DUSE_LONG_OPTIONS  prefix.c -o prefix[b
ld: library not found for -lgcc_s
collect2: error: ld returned 1 exit status
make: *** [prefix] Error 1
[q[q[qbuilder for `/nix/store/jfz8bqk06zlidl0y3h21g64wkbbixrl8-mktorrent-1.0.drv' failed with exit code 2
error: build of `/nix/store/jfz8bqk06zlidl0y3h21g64wkbbixrl8-mktorrent-1.0.drv' failed
```

Adding `gcc` to the `buildInputs` doesn't help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2676
