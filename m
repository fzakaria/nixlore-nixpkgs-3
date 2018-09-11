From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 6.14.3 -> 6.14.4
Date: Tue, 11 Sep 2018 03:55:12 +0000
Message-ID: <46507.c420138255@nixpkgs.nixlore.dev>
In-Reply-To: <46507@nixpkgs.nixlore.dev>
References: <46507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46507#issuecomment-420138255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46507&attempt_id=afc448d3-d5ef-4dd6-926d-e403bb6422f7)

Attempted: nodejs-10_x, nodejs-6_x

Partial log (click to expand)
```
../src/node_os.cc:437:19: note: suggested alternative: 'uv_os_getppid'
   const int err = uv_os_getpriority(pid, &priority);
                   ^~~~~~~~~~~~~~~~~
                   uv_os_getppid
make[1]: *** [node_lib.target.mk:203: /build/node-v10.10.0/out/Release/obj.target/node_lib/src/node_os.o] Error 1
make[1]: *** Waiting for unfinished jobs....
rm 1cc7f9ab7088e5ef22771d5ff3cb790f0300f539.intermediate 0f8d0cfb66d34d08a4014e1e2c8218d34ec514e8.intermediate 67fa8e7a4facf2af9d93ec13728ec88116084722.intermediate
make: *** [Makefile:99: node] Error 2
builder for '/nix/store/5xcf99b8mww4z9xwghsqpdg310bmqjp7-nodejs-10.10.0.drv' failed with exit code 2
error: build of '/nix/store/5xcf99b8mww4z9xwghsqpdg310bmqjp7-nodejs-10.10.0.drv' failed
```
