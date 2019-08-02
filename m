From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override idris-no-deps in idrisPackages for builtin packages
Date: Fri, 02 Aug 2019 13:37:55 +0000
Message-ID: <64807.c517703917@nixpkgs.nixlore.dev>
In-Reply-To: <64807@nixpkgs.nixlore.dev>
References: <64807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64807#issuecomment-517703917
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with non builtin packages as well. Also perhaps this is a better demonstration of the build time dependencies:
```
john@nixos ~> nix-store -qR (nix-store -qd (which idris)) | rg "idris"
/nix/store/zdr0rgq5yihqnsh33h37ijvn4br9ik8b-idris-1.3.1.tar.gz.drv
/nix/store/0bwklppaq97k1lnvcvkmh785h1xaqnxy-idris-1.3.1.drv
/nix/store/48g8bvqz32k0a2036qix3cfk9kjczml2-cabal2nix-idris.drv
/nix/store/phfzlbr1rcz03ch8nqpyxr40xbfxj43n-idris-1.3.2.drv
/nix/store/1n8fal7kzbyx3wd28z6fzbxwx2xcgm3d-idris-1.3.2.drv
/nix/store/vrz9l6khpky3imh936qwa9vmn5samna4-idris-1.3.1.drv
/nix/store/a4p15lvk5cd6hn5k02gc46zk94ycv9r8-idris-1.3.1.drv
/nix/store/bh4w423yx1rp1s421dk75zjdhkrp7h25-idris-prelude-1.3.1.drv
/nix/store/x0fbkv7xlmkidql7dsxwvj3r0ywddxwv-idris-1.3.1.drv
/nix/store/vh2wrmd824nbrcri9p2si2mnk17p88wp-idris-base-1.3.1.drv
/nix/store/v6r2dqqan1761z2zgk9xr2igsvkyi07a-idris-1.3.1.drv
/nix/store/ada4id6zcqihpwrydk3p7gwqdp5bgdb8-idris-array-2016-10-14.drv
/nix/store/padkv40fsmxwrz0nk6vpplmxy5l2gj0i-idris-1.3.2.drv
```
