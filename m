From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NodeJS: 10.5.0 -> 10.6.0
Date: Mon, 09 Jul 2018 10:01:03 +0000
Message-ID: <43250.c403427021@nixpkgs.nixlore.dev>
In-Reply-To: <43250@nixpkgs.nixlore.dev>
References: <43250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43250#issuecomment-403427021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43250&attempt_id=0cc74a9e-a1bf-4578-bd1a-d294cb57d6ea)

Attempted: nodejs-10_x

Partial log (click to expand)
```
../src/node_file.cc:1798:14: note: suggested alternative: 'uv_fs_fchown'
              uv_fs_lchown, *path, uid, gid);
              ^~~~~~~~~~~~
              uv_fs_fchown
make[1]: *** [node_lib.target.mk:199: /build/node-v10.6.0/out/Release/obj.target/node_lib/src/node_file.o] Error 1
make[1]: *** Waiting for unfinished jobs....
rm b3c905665560a85a76a3d20011e2f1d0b7ecfd2c.intermediate 3eb67091b6fface2c08474da83ef0e159377b361.intermediate
make: *** [Makefile:87: node] Error 2
builder for '/nix/store/ma3xq4qpc8d8dincgczyancl533s1v9f-nodejs-10.6.0.drv' failed with exit code 2
error: build of '/nix/store/ma3xq4qpc8d8dincgczyancl533s1v9f-nodejs-10.6.0.drv' failed
```
