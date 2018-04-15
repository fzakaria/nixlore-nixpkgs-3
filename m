From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Sun, 15 Apr 2018 13:06:45 +0000
Message-ID: <38794.c381405192@nixpkgs.nixlore.dev>
In-Reply-To: <38794@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#issuecomment-381405192
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having issues with `boost-test`. First I thought just copying would be enough (since the boost docs indicate sometiimes it is and `boost-process` is packaged that way). Unfortunately its not.

The build fails here:

```
Scanning dependencies of target doc-example53
[ 72%] Building CXX object CMakeFiles/doc-example53.dir/tmp/nix-build-boost-test-1.66.0.drv-0/source/doc/examples/example53.run-fail.cpp.o
[ 72%] Linking CXX executable static-library-custom-init-test
/nix/store/27x7pinqdsl9f3rpbm8bsszd9fhwq266-glibc-2.27/lib/crt1.o: In function `_start':
/build/glibc-2.27/csu/../sysdeps/x86_64/start.S:104: undefined reference to `main'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/static-library-custom-init-test.dir/build.make:96: static-library-custom-init-test] Error 1
make[1]: *** [CMakeFiles/Makefile2:5806: CMakeFiles/static-library-custom-init-test.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 72%] Linking CXX executable doc-example52
[ 72%] Built target doc-example52
[ 73%] Linking CXX executable doc-example51
[ 73%] Built target doc-example51
[ 74%] Linking CXX executable doc-example53
[ 74%] Built target doc-example53
make: *** [Makefile:95: all] Error 2
builder for '/nix/store/r9x5zbg7g01zlb1yzgqxksac7f9x83pg-boost-test-1.66.0.drv' failed with exit code 2
```

I don't know much about cmake or boost. Do you have an idea what the error might be? I pushed the update to `boost-test` (still not mergeable).
