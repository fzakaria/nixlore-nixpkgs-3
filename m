From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: Use same derivation whether cross compiling or not
Date: Fri, 30 Jun 2017 00:58:58 +0000
Message-ID: <26883.c312146640@nixpkgs.nixlore.dev>
In-Reply-To: <26883@nixpkgs.nixlore.dev>
References: <26883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26883#issuecomment-312146640
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next up seems to be:
````
  CCLD     isl_polyhedron_minimize
/nix/store/kaq3yynl3256pwx583nnzckyx3qz1029-aarch64-unknown-linux-gnu-binutils-2.28/bin/aarch64-unknown-linux-gnu-ld: warning: libgmp.so.10, needed by ./.libs/libisl.so, not found (try using -rpath or -rpath-link)
./.libs/libisl.so: undefined reference to `__gmpz_get_si'
...
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:1280: isl_polyhedron_detect_equalities] Error 1
make[2]: Leaving directory '/tmp/nix-build-isl-0.17.1-aarch64-unknown-linux-gnu.drv-0/isl-0.17.1'
make[1]: *** [Makefile:1536: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-isl-0.17.1-aarch64-unknown-linux-gnu.drv-0/isl-0.17.1'
make: *** [Makefile:1140: all] Error 2
builder for ‘/nix/store/679nzcjahsm7f1q3l648r4wy42nyh6p6-isl-0.17.1-aarch64-unknown-linux-gnu.drv’ failed with exit code 2
error: build of ‘/nix/store/679nzcjahsm7f1q3l648r4wy42nyh6p6-isl-0.17.1-aarch64-unknown-linux-gnu.drv’ failed
````
