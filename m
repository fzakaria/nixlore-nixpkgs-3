From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra build broken on master and 18.03
Date: Mon, 16 Apr 2018 11:30:14 +0000
Message-ID: <39001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39001
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://hydra.nixos.org/job/nixos/release-18.03/nixpkgs.hydra.x86_64-linux

Possibly a missing propagatedBuildInputs on boost?

Possibly related to: https://github.com/NixOS/nix/issues/1975
```
In file included from /nix/store/8hkymyx0gycwg23qibbyl7n410gxabf9-nix-2.0pre6137_e3cdcf89-dev/include/nix/derivations.hh:3:0,
                 from lib/Nix/Store.xs:11:
/nix/store/8hkymyx0gycwg23qibbyl7n410gxabf9-nix-2.0pre6137_e3cdcf89-dev/include/nix/types.hh:12:10: fatal error: boost/format.hpp: No such file or directory
 #include <boost/format.hpp>
          ^~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [mk/patterns.mk:3: lib/Nix/Store.o] Error 1
builder for '/nix/store/jzynkmchp1jf2j95q6lc5jmxldcx3jnf-nix-perl-2.0pre6137_e3cdcf89.drv' failed with exit code 2
cannot build derivation '/nix/store/a4z1c9agcliwjkr4xkq4wq8n0kb1wzx4-hydra-perl-deps.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9qms3966b6swqpyh1p1w76psachz41q0-hydra-2017-11-21.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9qms3966b6swqpyh1p1w76psachz41q0-hydra-2017-11-21.drv' failed
```
### Steps to reproduce
`nix-build '<nixpkgs>' -A hydra`

## Technical details

nixpkgs commit 41b1c57d8dd7a6791e90877e9d151fc9994318a1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39001
