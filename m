From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysdig: failure to build
Date: Wed, 27 Jun 2018 16:05:12 +0000
Message-ID: <42660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42660
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
builder for '/nix/store/wdy69i1ag6r62vmyjb1xc57x2mpvbvqc-sysdig-0.21.0.drv' failed with exit code 2; last 10 log lines:
  In file included from /nix/store/abvgccgkmw76bdd8gx0nll94lfrzxic8-jsoncpp-1.8.4/include/json/json.h:11:0,
                   from /build/source/userspace/libsinsp/event.h:20,
                   from /build/source/userspace/libsinsp/sinsp.h:72,
                   from /build/source/userspace/libsinsp/viewinfo.cpp:19:
  /nix/store/abvgccgkmw76bdd8gx0nll94lfrzxic8-jsoncpp-1.8.4/include/json/reader.h:35:83: note: declared here
   class JSONCPP_DEPRECATED("Use CharReader and CharReaderBuilder instead") JSON_API Reader {
                                                                                     ^~~~~~
  [ 93%] Linking CXX static library libsinsp.a
  [ 93%] Built target sinsp
  make: *** [Makefile:152: all] Error 2
cannot build derivation '/nix/store/jk4yg7zlwmcnb81gy6nl36q99h5nj612-kernel-modules.drv': 1 dependencies couldn't be built
```


### Steps to reproduce
`nixos-rebuild switch`-ing my machine from Nixpkgs commit `94bdeac70b34428108166e061db58712b179b404` to `14ca98e51e41dfa919f27a550b44d323f2d9900b` (tip of `master` as of Jun 27).


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.2, NixOS, 18.03.git.94bdeac (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.03.899.c87abfae79"`
 - nixpkgs: `/home/deepfire/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42660
