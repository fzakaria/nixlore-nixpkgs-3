From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Wed, 15 Aug 2018 18:43:15 +0000
Message-ID: <44904.c413295406@nixpkgs.nixlore.dev>
In-Reply-To: <44904@nixpkgs.nixlore.dev>
References: <44904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44904#issuecomment-413295406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44904&attempt_id=8a1d9481-6417-4ebf-a82e-a66ac0ec1295)

Attempted: ldc, dmd, dtools, dub

Partial log (click to expand)
```
   --test-compilers=/nix/store/1pq09qj6kdp6x32nvcwrr7bcdz3kw024-dmd-2.081.1/bin/dmd \

/nix/store/1pq09qj6kdp6x32nvcwrr7bcdz3kw024-dmd-2.081.1/bin/dmd -I../druntime/import -I../phobos -L-L../phobos/generated/osx/release/64 -m64 -fPIC -w -de -unittest -main -run rdmd.d
ld: warning: directory not found for option '-L../phobos/generated/osx/release/64'
/var/tmp/dmd_run0RKIdN: Permission denied
core.thread.ThreadError@core/thread.d(3200): Unable to load thread state
----------------
make: *** [posix.mak:124: test_rdmd] Error 255
builder for '/nix/store/qiasp4wlpdhfg908vlxby5nkb553rlkg-dtools-2.081.1.drv' failed with exit code 2
error: build of '/nix/store/qiasp4wlpdhfg908vlxby5nkb553rlkg-dtools-2.081.1.drv' failed
```
