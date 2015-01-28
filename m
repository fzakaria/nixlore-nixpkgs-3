From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xmonad is broken
Date: Wed, 28 Jan 2015 10:16:28 +0000
Message-ID: <6022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6022
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing xmonad result in the following error:
```
nixos-rebuild -I nixos=$NIXREPOS/nixos -I nixpkgs=$NIXREPOS switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/qi91gh7a621ikh6fk5czdjmx1r7lps3z-haskell-shelly-ghc7.8.4-1.5.6-shared.drv
  /nix/store/f4pdg2jl0cc3hdjhx5bpgznqbw810ay0-c2hs-0.20.1.drv
  /nix/store/ac6xpciydxjfbws3jj4rgj1mf5blp3wv-haskell-alsa-mixer-ghc7.8.4-0.2.0.2-shared.drv
  /nix/store/7y8xmgrda6xhgk9bmra8rx0ixb60ffng-xmobar-0.22.1.drv
  /nix/store/jbc2apqdbyd7a4lzpldzz9gk7zpccc8c-system-path.drv
  /nix/store/1hfp5k6xdl2kzwnc8iz03vr25h7j4iz7-unit-polkit.service.drv
  /nix/store/79c0anq8pfwp0h77lkiyimndc9fjbii6-haskell-env-ghc-7.8.4.drv
  /nix/store/plh7p0yvp560g2jab9i5xqm9iqibwylw-xsession.drv
  /nix/store/i0a4q0xmlymm1dn4iks2ii2a15w2dp00-desktops.drv
  /nix/store/mhs77cbgymzgzixb57b3bqv4dwdlx2ay-slim.cfg.drv
  /nix/store/xjgkn14jxlmzc61bxwz52lxrp1p3qdpw-unit-display-manager.service.drv
  /nix/store/8qz11xlk8kv4fzj5nx8r1z6wr9kw7daf-system-crontab.drv
  /nix/store/v41638skgj0kvxzb6qinf6nd6nmk17mh-unit-script.drv
  /nix/store/xvsr2m7y25j2wnwxnfygmldjzq8vfqk8-unit-cron.service.drv
  /nix/store/nw7c1pxg7f8njiw34iiqcyyb2y5rf3gp-system-units.drv
  /nix/store/ryi3cssh9xfdm91178z2mr2578vx5n21-dbus-conf.drv
  /nix/store/rrz6zzss8y2lkmxxgd0z3narsn1imr55-etc.drv
  /nix/store/7fl11cbqqnfydfxqyshsyf0czg6r1d4b-nixos-15.05.git.c3a1231.drv
these paths will be fetched (5.14 MiB download, 74.39 MiB unpacked):
  /nix/store/5lxch85m6ya5w8qi0acvfq0db75w1dma-haskell-hint-ghc7.8.4-0.4.2.1-shared
  /nix/store/acdw2l9326dd1ky0ryr2b2j37a4w7jgs-haskell-xmonad-contrib-ghc7.8.4-0.11.3-shared
  /nix/store/rjmyzlc53ivys42wbabl1nadjpslz59q-haskell-xmonad-extras-ghc7.8.4-0.12-shared
fetching path ‘/nix/store/5lxch85m6ya5w8qi0acvfq0db75w1dma-haskell-hint-ghc7.8.4-0.4.2.1-shared’...
fetching path ‘/nix/store/acdw2l9326dd1ky0ryr2b2j37a4w7jgs-haskell-xmonad-contrib-ghc7.8.4-0.11.3-shared’...
building path(s) ‘/nix/store/gj4kv59qs83cvy1zqv0igv4drj0jhds1-haskell-shelly-ghc7.8.4-1.5.6-shared’

*** Downloading ‘https://cache.nixos.org/nar/1gdil6843kvpsasd4h9lbk9fpna70b0vx2km22kj6iq5nbcimfpp.nar.xz’ to ‘/nix/store/5lxch85m6ya5w8qi0acvfq0db75w1dma-haskell-hint-ghc7.8.4-0.4.2.1-shared’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/09rdyfp78vknnxpsps925gs1hjksnmqz2f5vvnv2p1nrgz5sk4f3.nar.xz’ to ‘/nix/store/acdw2l9326dd1ky0ryr2b2j37a4w7jgs-haskell-xmonad-contrib-ghc7.8.4-0.11.3-shared’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0building /nix/store/gj4kv59qs83cvy1zqv0igv4drj0jhds1-haskell-shelly-ghc7.8.4-1.5.6-shared
unpacking sources
unpacking source archive /nix/store/1lnp4nj06vrkj1yjw1d1amj0c1l48zvg-shelly-1.5.6.tar.gz
source root is shelly-1.5.6
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-shelly-ghc7.8.4-1.5.6-shared.drv-0/Main.o )
Linking Setup ...
100  380k  100  380k    0     0   262k      0  0:00:01  0:00:01 --:--:--  262k

  3 4781k    3  169k    0     0   108k      0  0:00:43  0:00:01  0:00:42  108kconfigure flags: --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests  --with-gcc=cc --ghc-option=-optl=-Wl,-rpath=/nix/store/gj4kv59qs83cvy1zqv0igv4drj0jhds1-haskell-shelly-ghc7.8.4-1.5.6-shared/lib/ghc-7.8.4/shelly-1.5.6
Configuring shelly-1.5.6...
Setup: At least the following dependencies are missing:
monad-control >=0.3.2 && <0.4
builder for ‘/nix/store/qi91gh7a621ikh6fk5czdjmx1r7lps3z-haskell-shelly-ghc7.8.4-1.5.6-shared.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/f4pdg2jl0cc3hdjhx5bpgznqbw810ay0-c2hs-0.20.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ac6xpciydxjfbws3jj4rgj1mf5blp3wv-haskell-alsa-mixer-ghc7.8.4-0.2.0.2-shared.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7y8xmgrda6xhgk9bmra8rx0ixb60ffng-xmobar-0.22.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jbc2apqdbyd7a4lzpldzz9gk7zpccc8c-system-path.drv’: 1 dependencies couldn't be built
killing process 12748
cannot build derivation ‘/nix/store/7fl11cbqqnfydfxqyshsyf0czg6r1d4b-nixos-15.05.git.c3a1231.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7fl11cbqqnfydfxqyshsyf0czg6r1d4b-nixos-15.05.git.c3a1231.drv’ failed
```
Looking at the git log leads to commit 82aeda6d6b0b95ef2de2dfc14a844427ee6bdff9

cc @k0ral @Fuuzetsu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6022
