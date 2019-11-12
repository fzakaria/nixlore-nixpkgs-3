From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.3.18 -> 10.3.20
Date: Tue, 12 Nov 2019 19:33:58 +0000
Message-ID: <73267.c553078404@nixpkgs.nixlore.dev>
In-Reply-To: <73267@nixpkgs.nixlore.dev>
References: <73267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73267#issuecomment-553078404
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed:

```
builder for '/nix/store/8pm4jr9cji1yfk6gfbi1bazkssbgbh1a-mariadb-server-10.3.18.drv' failed with exit code 2; last 10 log lines:
        _auth_sha256_client in sha256_pw.c.o
    "_RSA_public_encrypt", referenced from:
        _auth_sha256_client in sha256_pw.c.o
    "_RSA_size", referenced from:
        _auth_sha256_client in sha256_pw.c.o
  ld: symbol(s) not found for architecture x86_64
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make[2]: *** [libmariadb/CMakeFiles/sha256_password.dir/build.make:84: libmariadb/sha256_password.so] Error 1
  make[1]: *** [CMakeFiles/Makefile2:605: libmariadb/CMakeFiles/sha256_password.dir/all] Error 2
  make: *** [Makefile:152: all] Error 2
cannot build derivation '/nix/store/58axybx0k1gg4svqqh4k25wyaavirj8s-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 1 copied (68.6 MiB), 62.7 MiB DL]
error: build of '/nix/store/58axybx0k1gg4svqqh4k25wyaavirj8s-env.drv' failed
1 package failed to build:
mariadb
```
