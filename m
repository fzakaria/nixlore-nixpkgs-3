From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs-6_x broken on darwin
Date: Thu, 14 Jul 2016 12:23:57 +0000
Message-ID: <16950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16950
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

**nodejs-6_x** fails to build on OSX:
```
nix-build-nodejs-6.2.2.drv-0/node-v6.2.2/out/Release/obj.target/node/src/fs_event_wrap.o ../src/fs_event_wrap.cc
In file included from ../src/async-wrap.cc:2:
In file included from ../src/async-wrap-inl.h:8:
In file included from ../src/base-object-inl.h:7:
In file included from ../src/env.h:7:
In file included from ../src/debug-agent.h:27:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
In file included from ../src/debug-agent.cc:22:
In file included from ../src/debug-agent.h:27:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
In file included from ../src/env.cc:1:
In file included from ../src/env.h:7:
In file included from ../src/debug-agent.h:27:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
In file included from ../test/cctest/util.cc:1:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
In file included from ../src/fs_event_wrap.cc:2:
In file included from ../src/async-wrap-inl.h:8:
In file included from ../src/base-object-inl.h:7:
In file included from ../src/env.h:7:
In file included from ../src/debug-agent.h:27:
../src/util.h:14:10: fatal error: 'tr1/type_traits' file not found
#include <tr1/type_traits>
         ^
1 error generated.
1 error generated.
node.target.mk:200: recipe for target '/private/var/folders/l7/bqwl4z8s45l_tk_406_bwjm40000gn/T/nix-build-nodejs-6.2.2.drv-0/node-v6.2.2/out/Release/obj.target/node/src/env.o' failed
make[1]: *** [/private/var/folders/l7/bqwl4z8s45l_tk_406_bwjm40000gn/T/nix-build-nodejs-6.2.2.drv-0/node-v6.2.2/out/Release/obj.target/node/src/env.o] Error 1
make[1]: *** Waiting for unfinished jobs....
node.target.mk:200: recipe for target '/private/var/folders/l7/bqwl4z8s45l_tk_406_bwjm40000gn/T/nix-build-nodejs-6.2.2.drv-0/node-v6.2.2/out/Release/obj.target/node/src/debug-agent.o' failed
```
### Steps to reproduce

`$ nix-build -A nodejs-6_x`
## Technical details
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16950
