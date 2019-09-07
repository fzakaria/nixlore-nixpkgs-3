From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak cachix, hnix, hnix-store-remote
Date: Sat, 07 Sep 2019 16:54:00 +0000
Message-ID: <68272.c529125445@nixpkgs.nixlore.dev>
In-Reply-To: <68272@nixpkgs.nixlore.dev>
References: <68272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68272#issuecomment-529125445
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arf even if I remove that line, then I end up with
```
Building library for cachix-0.3.0..
[ 1 of 18] Compiling Cachix.Client.Config.Orphans ( src/Cachix/Client/Config/Orphans.hs, dist/build/Cachix/Client/Config/Orphans.o )
[ 2 of 18] Compiling Cachix.Client.Config ( src/Cachix/Client/Config.hs, dist/build/Cachix/Client/Config.o )
[ 3 of 18] Compiling Cachix.Client.Exception ( src/Cachix/Client/Exception.hs, dist/build/Cachix/Client/Exception.o )
[ 4 of 18] Compiling Cachix.Client.NetRc ( src/Cachix/Client/NetRc.hs, dist/build/Cachix/Client/NetRc.o )
[ 5 of 18] Compiling Cachix.Client.NixConf ( src/Cachix/Client/NixConf.hs, dist/build/Cachix/Client/NixConf.o )
[ 6 of 18] Compiling Cachix.Client.InstallationMode ( src/Cachix/Client/InstallationMode.hs, dist/build/Cachix/Client/InstallationMode.o )
[ 7 of 18] Compiling Cachix.Client.NixVersion ( src/Cachix/Client/NixVersion.hs, dist/build/Cachix/Client/NixVersion.o )
[ 8 of 18] Compiling Cachix.Client.Secrets ( src/Cachix/Client/Secrets.hs, dist/build/Cachix/Client/Secrets.o )
[ 9 of 18] Compiling Cachix.Client.Store.Context ( src/Cachix/Client/Store/Context.hs, dist/build/Cachix/Client/Store/Context.o )
[10 of 18] Compiling Cachix.Client.Store ( src/Cachix/Client/Store.hs, dist/build/Cachix/Client/Store.o )

In file included from /nix/store/k4ldd0sadcin0hcvmmpfm1xzfc4j2nyv-nix-2.3-dev/include/nix/util.hh:3:0: error:
    0,
                     from /nix/store/k4ldd0sadcin0hcvmmpfm1xzfc4j2nyv-nix-2.3-dev/include/nix/shared.hh:3,
                     from /build/ghc10822_0/ghc_55.cpp:6:

/nix/store/k4ldd0sadcin0hcvmmpfm1xzfc4j2nyv-nix-2.3-dev/include/nix/types.hh:12:10: error:
     fatal error: boost/format.hpp: No such file or directory
     #include <boost/format.hpp>
              ^~~~~~~~~~~~~~~~~~
   |
12 | #include <boost/format.hpp>
   |          ^

```
feels like cachix is often broken on unstable sadly :(
