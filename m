From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Mon, 12 Nov 2018 10:17:09 +0000
Message-ID: <50246.c437827045@nixpkgs.nixlore.dev>
In-Reply-To: <50246@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#issuecomment-437827045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50246&attempt_id=050415fd-155b-4b4d-8f53-f825c2354f41)

Attempted: libredirect

Partial log (click to expand)
```
'libredirect.dylib' -> '/nix/store/qcbmwjzbdgghjnrl0z3ah38n5hiva176-libredirect-0/lib/libredirect.dylib'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qcbmwjzbdgghjnrl0z3ah38n5hiva176-libredirect-0/lib
patching script interpreter paths in /nix/store/qcbmwjzbdgghjnrl0z3ah38n5hiva176-libredirect-0
running install tests
Assertion failed: (stat(TESTPATH, &testsb) != -1), function main, file test.c, line 50.
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: line 1305: 17906 Abort trap: 6           NIX_REDIRECTS="/foo/bar/test=/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/true" DYLD_INSERT_LIBRARIES="$out/lib/libredirect$shlibext" DYLD_FORCE_FLAT_NAMESPACE=1 ./test
builder for '/nix/store/abn55bz07azlgx7i2bvbs4j1dgspnsi0-libredirect-0.drv' failed with exit code 134
error: build of '/nix/store/abn55bz07azlgx7i2bvbs4j1dgspnsi0-libredirect-0.drv' failed
```
