From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Fri, 13 Nov 2015 09:37:07 +0000
Message-ID: <10834.c156377890@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-156377890
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Thanks! This part of R build passes. However I've got another problem when going further in the build. R configure phase fails with:

```
these derivations will be built:
  /nix/store/kf7acrwhkg8bcw3v6xypxysc8f6qvbpp-R-3.2.2.drv
[...]
checking for ICU... no
checking for ucol_open in -licucore... no
configure: error: library 'icucore' is required for ICU
builder for ‘/nix/store/kf7acrwhkg8bcw3v6xypxysc8f6qvbpp-R-3.2.2.drv’ failed with exit code 1
```

After investigating, the config.log contained:

```
configure:31402: checking for ICU
configure:31437: /nix/store/k1fixzniy03pwdkqj5a7hv5rr0mzl12s-gfortran-5.1.0/bin/gcc -o conftest -g -O2 -fPIC    -L/nix/store/4nyafgv34h1vhxjvb17jcpkkx6p1f7r0-clang-3.6.2/lib conftest.c -lm  -licuuc -licui18n >&5
conftest.c:211:28: fatal error: unicode/utypes.h: No such file or directory
compilation terminated.
[...]
configure:31464: checking for ucol_open in -licucore
configure:31497: /nix/store/k1fixzniy03pwdkqj5a7hv5rr0mzl12s-gfortran-5.1.0/bin/gcc -o conftest -g -O2 -fPIC    -L/nix/store/4nyafgv34h1vhxjvb17jcpkkx6p1f7r0-clang-3.6.2/lib conftest.c -licucore  -lm  >&5
ld: library not found for -licucore
collect2: error: ld returned 1 exit status
```
