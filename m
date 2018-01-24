From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bootstrapping Nix to custom location fails
Date: Wed, 24 Jan 2018 16:44:03 +0000
Message-ID: <34236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34236
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bootstrapping from an existing `nixUnstable` at a custom location, to a new custom location, fails with
```
nix build attr -f .
builder for '/lab2/pc_nix_store/nix/store/k96fhj6n2jh6cl0ycmn23x9bkpl2jz4d-attr-2.4.47.drv' failed with exit code 2; last 10 log lines:
  make[1]: Entering directory '/build/attr-2.4.47/attr'
  ../include/install-sh -o 1000 -g 100 -m 755 -d /lab2/pc_nix_store/nix/store/13h2kccf6bbxgvghfqlhzhy15rb1bbkq-attr-2.4.47-bin/bin
  ../include/install-sh: line 152: getopts: not found
  cp: invalid option -- 'o'
  Try 'cp --help' for more information.
  Makefile:32: recipe for target 'install' failed
  make[1]: *** [install] Error 1
  make[1]: Leaving directory '/build/attr-2.4.47/attr'
  Makefile:101: recipe for target 'attr-install' failed
  make: *** [attr-install] Error 2
[0 built (1 failed)]
error: build of '/lab2/pc_nix_store/nix/store/k96fhj6n2jh6cl0ycmn23x9bkpl2jz4d-attr-2.4.47.drv' failed
```

```
allow-import-from-derivation = true
allow-new-privileges = false
allow-unsafe-native-code-during-evaluation = false
allowed-impure-host-deps = 
allowed-uris = 
allowed-users = *
auto-optimise-store = false
build-hook = /lab2/pc_nix_store/nix/store/sj9dj5rhm92v35iw0xaz7hmhbghgyj4z-nix-unstable-1.12pre5810_5d5b931f/libexec/nix/build-remote
build-poll-interval = 5
build-users-group = nixbld
builders = @/etc/nix-install/etc/nix/machines
compress-build-log = true
connect-timeout = 0
cores = 1
diff-hook = 
enforce-determinism = true
extra-sandbox-paths = 
extra-substituters = 
fallback = false
filter-syscalls = true
fsync-metadata = true
gc-check-reachability = false
gc-reserved-space = 8388608
hashed-mirrors = http://tarballs.nixos.org/
http-connections = 25
http2 = true
impersonate-linux-26 = false
keep-build-log = true
keep-derivations = true
keep-env-derivations = false
keep-failed = false
keep-going = false
keep-outputs = false
max-build-log-size = 0
max-free = 18446744073709551615
max-jobs = 32
max-silent-time = 0
min-free = 0
netrc-file = /etc/nix-install/etc/nix/netrc
pre-build-hook = 
print-missing = true
repeat = 0
require-sigs = true
restrict-eval = false
run-diff-hook = false
sandbox = true
sandbox-build-dir = /build
sandbox-dev-shm-size = 50%
sandbox-paths = /bin/sh=/lab2/pc_nix_store/nix/store/y8s1p2fgxpcgmbxzwm6d23ggwkkvm56j-busybox-1.27.2/bin/busybox
secret-key-files = 
signed-binary-caches = *
store = auto
substituters = https://cache.nixos.org/
sync-before-registering = false
system = x86_64-linux
tarball-ttl = 3600
timeout = 0
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
trusted-substituters = 
trusted-users = root
use-case-hack = false
use-sqlite-wal = true
use-substitutes = true
user-agent-suffix = 
```

Nixpkgs at b222a0713f4a689519686421b3fbf5ca0c9bd3da

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34236
