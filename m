From: "connected-mhuanghobbs" <connected-mhuanghobbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build for gnumach-headers fails on osx 14.5.0
Date: Mon, 07 Nov 2016 21:10:51 +0000
Message-ID: <20243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20243
X-GitHub-Login: connected-mhuanghobbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Build for gnumach-headers fails on osx 14.5.0

### Steps to reproduce
try to build any gnumach-headers or any package depending on it

## Technical details

* System: `Darwin 14.5.0 Darwin Kernel Version 14.5.0`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `17.03pre94828.ecbb932`

Build log (middle omitted for brevity):

```
installing ‘mig-20100512’
these derivations will be built:
  /nix/store/0s93k5h5y9v4a8dx5zw9vzax37xq9jbi-gnumach-headers-20120303.drv
  /nix/store/rn6xxmjcy60ckf3hnmdgrna598i7wbvd-mig-4fee6a5.drv
  /nix/store/rjkdnk16njlhjlj3qpcqvdv9gdqh0s3a-mig-20100512.drv
building path(s) ‘/nix/store/m109m9nljxna62k5jmr88spyq60nr7m1-gnumach-headers-20120303’
unpacking sources
unpacking source archive /nix/store/wpc4d1zdfxla3akx7a4m6q501xjf885s-gnumach-2a603e8
...
./doc/mach.texi:845: @itemx must follow @item
./doc/mach.texi:873: @itemx must follow @item
make[1]: *** [Makefile:6613: doc/mach.info] Error 1
make[1]: Leaving directory '/private/var/folders/_f/09m12zw96d98ynr3x82jv2580000gn/T/nix-build-gnumach-headers-20120303.drv-0/gnumach-2a603e8'
make: *** [Makefile:6883: install-data-recursive] Error 1
builder for ‘/nix/store/0s93k5h5y9v4a8dx5zw9vzax37xq9jbi-gnumach-headers-20120303.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/rjkdnk16njlhjlj3qpcqvdv9gdqh0s3a-mig-20100512.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rjkdnk16njlhjlj3qpcqvdv9gdqh0s3a-mig-20100512.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20243
