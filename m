From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 14:28:16 +0000
Message-ID: <42807.c412346610@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-412346610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=9da27660-37ee-4c85-9e74-121fefbf6461)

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
cannot build derivation '/nix/store/q3bkkl9r9zikdk9j77dh9n2an0cr6vdb-python2.7-mxnet-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/74rzqx03va1avfkqv3i0x2lqla1ks6z1-python3.6-mxnet-1.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/74rzqx03va1avfkqv3i0x2lqla1ks6z1-python3.6-mxnet-1.2.0.drv', '/nix/store/q3bkkl9r9zikdk9j77dh9n2an0cr6vdb-python2.7-mxnet-1.2.0.drv' failed
```
