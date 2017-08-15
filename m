From: "JaniM" <JaniM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: 3.0.4 -> 3.0.5
Date: Tue, 15 Aug 2017 12:34:00 +0000
Message-ID: <24782.c322454224@nixpkgs.nixlore.dev>
In-Reply-To: <24782@nixpkgs.nixlore.dev>
References: <24782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24782#issuecomment-322454224
X-GitHub-Login: JaniM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric Doesn't build with `githubSupport` enabled.

```nix
(pkgs.polybar.override { i3Support = true; githubSupport = true; })
```

```
[ 67%] Building CXX object bin/CMakeFiles/polybar.dir/utils/factory.cpp.o
[ 68%] Building CXX object bin/CMakeFiles/polybar.dir/utils/file.cpp.o
[ 69%] Building CXX object bin/CMakeFiles/polybar.dir/utils/http.cpp.o
/tmp/nix-build-polybar-3.0.5.drv-0/polybar-4e2e2a7/src/utils/http.cpp:2:28: fatal error: curl/curlbuild.h: No such file or directory
compilation terminated.
make[2]: *** [bin/CMakeFiles/polybar.dir/build.make:1311: bin/CMakeFiles/polybar.dir/utils/http.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:516: bin/CMakeFiles/polybar.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/05kdm0xn4pldyghh25z7pkz4a1lx28ff-polybar-3.0.5.drv’ failed with exit code 2
```

Ftr,

```nix
(pkgs.polybar.override { i3Support = true; githubSupport = false; })
```

builds fine.
