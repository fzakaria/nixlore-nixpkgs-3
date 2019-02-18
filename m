From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clmagma: init at 1.3
Date: Mon, 18 Feb 2019 04:48:30 +0000
Message-ID: <54967.c464582986@nixpkgs.nixlore.dev>
In-Reply-To: <54967@nixpkgs.nixlore.dev>
References: <54967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54967#issuecomment-464582986
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a NixOS machine, I ran

```
nix-review pr 54967
```

and got this build failure
```
builder for '/nix/store/aa88m794ffdnhi3xnqhzi5wjxlry7k4i-clblas-2.12.drv' failed with exit code 2; last 10 log lines:
                                                 ~~~~~~~^
       ValuesIn(orderSet), ValuesIn(uploSet), ValuesIn(transSet),
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       Values(QUEUES_TEST_MATRIX_SIZES), Values(QUEUES_TEST_MATRIX_SIZES),
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       Values(clMath::ExtraTestSizes()), ValuesIn(numQueues)));
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  make[2]: *** [tests/CMakeFiles/test-medium.dir/build.make:700: tests/CMakeFiles/test-medium.dir/correctness/test-correctness.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:400: tests/CMakeFiles/test-medium.dir/all] Error 2
  make: *** [Makefile:152: all] Error 2
cannot build derivation '/nix/store/il4ixcf3l4hbqfmq3s1m8wa2gq5xi8jx-clmagma-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zjnr063zj7l275chdmn98b7dls5gm831-env.drv': 1 dependencies couldn't be built
```

It looks like there is some issue with clblas
