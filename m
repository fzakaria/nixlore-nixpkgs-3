From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.26.2 -> 1.27.0
Date: Fri, 22 Jun 2018 00:22:55 +0000
Message-ID: <42348.c399283069@nixpkgs.nixlore.dev>
In-Reply-To: <42348@nixpkgs.nixlore.dev>
References: <42348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42348#issuecomment-399283069
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still need some work:
```
> Bootstrap
running: "/nix/store/5grn0alv350ymxvjjn92lf5cr2d3gq3j-rustc-bootstrap-1.26.2/bin/cargo" "test" "--"
   Compiling ansi_term v0.11.0
   Compiling difference v2.0.0
   Compiling pretty_assertions v0.5.1
   Compiling bootstrap v0.0.0 (file:///tmp/nix-build-rustc-1.27.0.drv-2/rustc-1.27.0-src/src/bootstrap)
    Finished dev [unoptimized] target(s) in 25.3 secs
     Running /tmp/nix-build-rustc-1.27.0.drv-2/rustc-1.27.0-src/build/bootstrap/debug/deps/bootstrap-1d38a3d59be9ff01
running 9 tests
error: test failed, to rerun pass '--lib'
command did not execute successfully: "/nix/store/5grn0alv350ymxvjjn92lf5cr2d3gq3j-rustc-bootstrap-1.26.2/bin/cargo" "test" "--"
expected success, got: exit code: 1
Traceback (most recent call last):
  File "/tmp/nix-build-rustc-1.27.0.drv-2/rustc-1.27.0-src/src/bootstrap/bootstrap.py", line 817, in <module>
    main()
  File "/tmp/nix-build-rustc-1.27.0.drv-2/rustc-1.27.0-src/src/bootstrap/bootstrap.py", line 800, in main
    bootstrap(help_triggered)
  File "/tmp/nix-build-rustc-1.27.0.drv-2/rustc-1.27.0-src/src/bootstrap/bootstrap.py", line 791, in bootstrap
    run(args, env=env, verbose=build.verbose)
  File "/tmp/nix-build-rustc-1.27.0.drv-2/rustc-1.27.0-src/src/bootstrap/bootstrap.py", line 148, in run
    raise RuntimeError(err)
RuntimeError: failed to run: /tmp/nix-build-rustc-1.27.0.drv-2/rustc-1.27.0-src/build/bootstrap/debug/bootstrap test --jobs 1 -v
make: *** [Makefile:58: check] Error 1
builder for '/nix/store/5bm7kg8zf8vma77dpz2ii32kq00wy09b-rustc-1.27.0.drv' failed with exit code 2
error: build of '/nix/store/5bm7kg8zf8vma77dpz2ii32kq00wy09b-rustc-1.27.0.drv' failed
```
