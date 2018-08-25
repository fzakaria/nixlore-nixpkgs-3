From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 25 Aug 2018 20:30:41 +0000
Message-ID: <42807.c415994654@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-415994654
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42807&attempt_id=19f9e6d6-9f36-440b-8b9f-81dc8fbe15c9)

Attempted: mxnet

Partial log (click to expand)
```
/build/incubator-mxnet/3rdparty/dmlc-core/include/dmlc/././optional.h:56:7: warning: '*((void*)&<anonymous> +20)' may be used uninitialized in this function [-Wmaybe-uninitialized]
       new (&val) T(other.value());
       ^~~
/build/incubator-mxnet/3rdparty/dmlc-core/include/dmlc/././optional.h:56:7: warning: '*((void*)&<anonymous> +28)' may be used uninitialized in this function [-Wmaybe-uninitialized]
/build/incubator-mxnet/3rdparty/dmlc-core/include/dmlc/././optional.h:56:7: warning: '*((void*)&<anonymous> +36)' may be used uninitialized in this function [-Wmaybe-uninitialized]
[ 62%] Linking CXX static library libmxnet.a
[ 62%] Built target mxnet_static
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/ikhnf36pac97vf1b7rjvmnzdgrj0d86b-mxnet-1.2.0.drv' failed with exit code 2
error: build of '/nix/store/ikhnf36pac97vf1b7rjvmnzdgrj0d86b-mxnet-1.2.0.drv' failed
```
