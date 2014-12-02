From: "photex" <photex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OSX 10.10 fails to build anything relying on `gnum4`
Date: Tue, 02 Dec 2014 19:32:40 +0000
Message-ID: <5210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5210
X-GitHub-Login: photex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnum4 isn't able to be compiled on OSX Yosemite:

```
/Applications/Xcode.app/Contents/Developer/usr/bin/make  all-recursive
  CC       copy-acl.o
  CC       set-acl.o
  CC       allocator.o
  CC       areadlink.o
  CC       areadlinkat.o
areadlinkat.c:44:53: error: use of undeclared identifier 'readlinkat'; did you mean 'areadlinkat'?
  return careadlinkat (fd, filename, NULL, 0, NULL, readlinkat);
                                                    ^~~~~~~~~~
                                                    areadlinkat
areadlinkat.c:42:1: note: 'areadlinkat' declared here
areadlinkat (int fd, char const *filename)
^
areadlinkat.c:44:53: warning: incompatible pointer types passing 'char *(int, const char *)' to parameter of type 'ssize_t (*)(int, const char *, char *, size_t)' [-Wincompatible-pointer-types]
  return careadlinkat (fd, filename, NULL, 0, NULL, readlinkat);
                                                    ^~~~~~~~~~
./careadlinkat.h:54:31: note: passing argument to parameter 'preadlinkat' here
                    ssize_t (*preadlinkat) (int, char const *,
                              ^
1 warning and 1 error generated.
make[4]: *** [areadlinkat.o] Error 1
make[3]: *** [all-recursive] Error 1
make[2]: *** [all] Error 2
make[1]: *** [all-recursive] Error 1
make: *** [all] Error 2
builder for `/nix/store/lmmgbk9bcsk4g0rszkn252ya5v8qj0k0-gnutar-1.27.1.drv' failed with exit code 2
building path(s) `/nix/store/ihvd6wsa5nfibv5isylp96xbc4za3vri-gnum4-1.4.17'
cannot build derivation `/nix/store/66laab70yh67yfq3r6vp20qmg8ddlsk1-stdenv.drv': 1 dependencies couldn't be built
killing process 64600
cannot build derivation `/nix/store/w1sza2j20hsv0qmqa3k66dcxa9c4036b-gnum4-1.4.17.drv': 1 dependencies couldn't be built
error: build of `/nix/store/w1sza2j20hsv0qmqa3k66dcxa9c4036b-gnum4-1.4.17.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5210
