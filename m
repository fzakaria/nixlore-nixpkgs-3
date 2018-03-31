From: "eschnett" <eschnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install `gnumake` on MacOS
Date: Sat, 31 Mar 2018 20:32:16 +0000
Message-ID: <38257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38257
X-GitHub-Login: eschnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to install `gnumake` on MacOS, the install aborts with

```
gcr5ic6mrhqvbf1askrlf-gnumake-4.2.90pre2491_48c8a11/lib\" -DINCLUDEDIR=\"/nix/store/6aynfx4wrbsgcr5ic6mrhqvbf1askrlf-gnumake-4.2.90pre2491_48c8a11/include\" -DLOCALEDIR=\"/nix/store/6aynfx4wrbsgcr5ic6mrhqvbf1askrlf-gnumake-4.2.90pre2491_48c8a11/share/locale\"  -DMAKE_MAINTAINER_MODE   -Wall -Wextra -Werror -Wwrite-strings -Wshadow -Wpointer-arith -Wdeclaration-after-statement -Wbad-function-cast -Wformat-security -Wtype-limits -Wunused-but-set-parameter -Wlogical-op -Wignored-qualifiers -Wformat-signedness -Wduplicated-cond -g -O2 -c -o src/ar.o src/ar.c
error: unknown warning option '-Wunused-but-set-parameter'; did you mean '-Wunused-parameter'? [-Werror,-Wunknown-warning-option]
error: unknown warning option '-Wlogical-op'; did you mean '-Wlong-long'? [-Werror,-Wunknown-warning-option]
error: unknown warning option '-Wformat-signedness' [-Werror,-Wunknown-warning-option]
error: unknown warning option '-Wduplicated-cond'; did you mean '-Wduplicate-enum'? [-Werror,-Wunknown-warning-option]
make[1]: *** [Makefile:890: src/ar.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gnumake-4.2.90pre2491_48c8a11.drv-0/make-48c8a116a914a325a0497721f5d8b58d5bba34d4'
make: *** [Makefile:985: all-recursive] Error 1
builder for '/nix/store/0in971qbdzdsbv3m113hbmngqbhmcx8k-gnumake-4.2.90pre2491_48c8a11.drv' failed with exit code 2
error: build of '/nix/store/0in971qbdzdsbv3m113hbmngqbhmcx8k-gnumake-4.2.90pre2491_48c8a11.drv' failed
```

This might be because Nix on MacOS uses a different (older) GCC version than Nix on other operating systems.

### Steps to reproduce

On MacOS (High Sierra), install nix 2.0, then type `nix-env -i gnumake`.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(eschnett): `""`
 - channels(root): `"nixpkgs-18.09pre133932.ee28e35ba37"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38257
