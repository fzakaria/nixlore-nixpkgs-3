From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 15:02:17 +0000
Message-ID: <42807.c412348763@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-412348763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=c48ce32e-eefe-428d-9a25-dfe5acccf813)

Attempted: python2.pkgs.mxnet, python3.pkgs.mxnet

Partial log (click to expand)
```
       ^~~
/build/incubator-mxnet/3rdparty/dmlc-core/include/dmlc/././optional.h:56:7: warning: '*((void*)&<anonymous> +28)' may be used uninitialized in this function [-Wmaybe-uninitialized]
/build/incubator-mxnet/3rdparty/dmlc-core/include/dmlc/././optional.h:56:7: warning: '*((void*)&<anonymous> +36)' may be used uninitialized in this function [-Wmaybe-uninitialized]
[ 62%] Linking CXX static library libmxnet.a
[ 62%] Built target mxnet_static
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/441s0xbzrha36xz9v8db2aa200ylwy5n-mxnet-1.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/lpyc7kmqd4hq78k3q5fy4xn69d1lz77a-python2.7-mxnet-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b5gqglpvb0f1jm1ks2226g44arnf4gh9-python3.6-mxnet-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b5gqglpvb0f1jm1ks2226g44arnf4gh9-python3.6-mxnet-1.2.0.drv', '/nix/store/lpyc7kmqd4hq78k3q5fy4xn69d1lz77a-python2.7-mxnet-1.2.0.drv' failed
```
