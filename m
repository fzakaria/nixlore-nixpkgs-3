From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix CoreCLR
Date: Thu, 05 Oct 2017 14:39:48 +0000
Message-ID: <25498.c334485664@nixpkgs.nixlore.dev>
In-Reply-To: <25498@nixpkgs.nixlore.dev>
References: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498#issuecomment-334485664
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to jump on this and help. But I am trying to make an attempt upgrading it in the same time (coreclr 2.0.0). Currently it fails on build step complaining about glibc header:

```
...
In file included from /tmp/nix-build-coreclr-2.0.0.drv-0/coreclr-v2.0.0-src/src/pal/src/cruntime/file.cpp:22:
In file included from /tmp/nix-build-coreclr-2.0.0.drv-0/coreclr-v2.0.0-src/src/pal/src/include/pal/palinternal.h:578:
In file included from /nix/store/g65l985579ri87i8m3906a2nmyrl24a2-gcc-6.4.0/include/c++/6.4.0/stdlib.h:30:
/nix/store/zsfnlmvw8k7akg1s0ypdy5jd1kq0d8hn-glibc-2.25-49-dev/include/stdlib.h:63:5: error: typedef redefinition with different types ('struct DUMMY_div_t' vs 'struct DUMMY_div_t')
  } div_t;
    ^
/tmp/nix-build-coreclr-2.0.0.drv-0/coreclr-v2.0.0-src/src/pal/src/include/pal/palinternal.h:163:15: note: expanded from macro 'div_t'
#define div_t DUMMY_div_t
              ^
/tmp/nix-build-coreclr-2.0.0.drv-0/coreclr-v2.0.0-src/src/pal/inc/pal.h:5171:3: note: previous definition is here
} div_t;
  ^
/tmp/nix-build-coreclr-2.0.0.drv-0/coreclr-v2.0.0-src/src/pal/src/include/pal/palinternal.h:163:15: note: expanded from macro 'div_t'
#define div_t DUMMY_div_t
              ^
1 error generated.
make[2]: *** [src/pal/src/CMakeFiles/coreclrpal.dir/build.make:63: src/pal/src/CMakeFiles/coreclrpal.dir/cruntime/file.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:281: src/pal/src/CMakeFiles/coreclrpal.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
...
```

I can see that there is an assumption for coreclr to be compatible with glibc coming from ubuntu 14.04 which is `2.19` whether in nix it is `2.25`. @copumpkin @baracoder @obadz Is that the issue that others observe as well or am I just doing something wrong?
