From: "eschnett" <eschnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build "intltool" from source
Date: Wed, 02 Aug 2017 19:13:06 +0000
Message-ID: <27880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27880
X-GitHub-Login: eschnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed nix on Red Hat 7.2 where I don't have root access, following https://github.com/eschnett/nix-no-root . Consequently I have to build all packages from source.

I am using nixpkgs release-17.03.

When I try to install `caira`
```
nix-env -f "$NIXROOT/nixpkgs" -i -A cairo
```
then I receive this error:

```
 /home/eschnett/nix/store/i8gdy2rfvx0m6v556j8wh89wpz8i18rr-coreutils-8.26/bin/mkdir -p '/home/eschnett/nix/store/gkx8wh5hnpgfa96n10xv5bmr8g1frq9f-pixman-0.34.0/
lib/pkgconfig'
 /home/eschnett/nix/store/i8gdy2rfvx0m6v556j8wh89wpz8i18rr-coreutils-8.26/bin/install -c -m 644 pixman-1.pc '/home/eschnett/nix/store/gkx8wh5hnpgfa96n10xv5bmr8g
1frq9f-pixman-0.34.0/lib/pkgconfig'
make[2]: Leaving directory '/tmp/nix-build-pixman-0.34.0.drv-0/pixman-0.34.0'
make[1]: Leaving directory '/tmp/nix-build-pixman-0.34.0.drv-0/pixman-0.34.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /home/eschnett/nix/store/gkx8wh5hnpgfa96n10xv5bmr8g1frq9f-pixman-0.34.0
shrinking /home/eschnett/nix/store/gkx8wh5hnpgfa96n10xv5bmr8g1frq9f-pixman-0.34.0/lib/libpixman-1.so.0.34.0
stripping (with flags -S) in /home/eschnett/nix/store/gkx8wh5hnpgfa96n10xv5bmr8g1frq9f-pixman-0.34.0/lib
patching script interpreter paths in /home/eschnett/nix/store/gkx8wh5hnpgfa96n10xv5bmr8g1frq9f-pixman-0.34.0
building path(s) _/home/eschnett/nix/store/p0nv96gr51qsijfqqws7rlw3viw8yxvg-perl-5.22.patch_

trying https://anonscm.debian.org/viewvc/pkg-gnome/desktop/unstable/intltool/debian/patches/perl5.22-regex-fixes.patch?revision=47258&view=co
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download perl-5.22.patch from any mirror
builder for _/home/eschnett/nix/store/zkswdkqjfwdkgyd0kzdyzvzxs7hrrgmn-perl-5.22.patch.drv_ failed with exit code 1
cannot build derivation _/home/eschnett/nix/store/s0cp2ppri7ifv36sd0p39j3cggrpk49k-intltool-0.51.0.drv_: 1 dependencies couldn't be built
building path(s) _/home/eschnett/nix/store/9ca471va7x4am2mm6mxq6iqw9dma78gf-perl-File-Slurp-Tiny-0.004_, _/home/eschnett/nix/store/ql6ijay0w9cimynn36zahcazfjyh2d5m-perl-File-Slurp-Tiny-0.004-devdoc_
cannot build derivation _/home/eschnett/nix/store/nziqd3pfa2yip4dkdf51b87qnpjcrc1a-gnome-doc-utils-0.20.10.drv_: 1 dependencies couldn't be built
cannot build derivation _/home/eschnett/nix/store/31mx1f6583j8qcbd3xg6bvxdbv8prbiw-mesa-noglu-17.0.7.drv_: 1 dependencies couldn't be built
killing process 21247
```

Apparently a required patch for `intltool` is no longer available.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27880
