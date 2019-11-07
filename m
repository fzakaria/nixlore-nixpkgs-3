From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zola 0.9.0 doesn't build on darwin
Date: Thu, 07 Nov 2019 11:04:54 +0000
Message-ID: <72972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72972
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tried upgrading to zola 0.9.0, but it errored out.

**To Reproduce**
```
$ nix-env -iA nixpkgs.zola
[...]
copying path '/nix/store/cprhinjsxmklg0hyx3d5x67wj2y4flyx-zola-0.9.0-vendor' from 'https://cache.nixos.org'...
creating directory '/nix/store/cprhinjsxmklg0hyx3d5x67wj2y4flyx-zola-0.9.0-vendor/sass-sys/libsass/test/e2e/unicode-pwd/Sáss-UŢF8': File exists
copying path '/nix/store/ca22h96ag2fq0laa8v91vnv0pyy87sfc-cctools-binutils-darwin' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/wrf12lgzp853qh9i4mhl5kk6crcq42q0-zola-0.9.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wrf12lgzp853qh9i4mhl5kk6crcq42q0-zola-0.9.0.drv' failed
```

**Expected behavior**
Zola 0.9 can be installed.

**Additional context**
```
$ sw_vers
ProductName:	Mac OS X
ProductVersion:	10.13.6
BuildVersion:	17G4015
$ uname -a
Darwin ph-mbp.local 17.7.0 Darwin Kernel Version 17.7.0: Fri Nov  2 20:43:16 PDT 2018; root:xnu-4570.71.17~1/RELEASE_X86_64 x86_64
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- zola
# a list of nixos modules affected by the problem
module:
```

cc @dywedir (maintainer of the package)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72972
