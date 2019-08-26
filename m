From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 19.03: stable nvidia driver doesn't build with kernel 5.2.x (pkgs.linuxPackages_latest)
Date: Mon, 26 Aug 2019 07:50:01 +0000
Message-ID: <67482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67482
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I upgraded my local nixpkgs checkout today, and couldn't rebuild my system. Probably due to the kernel being upgraded to 5.2.x.

```
$ nix build nixpkgs.linuxPackages_latest.nvidia_x11
builder for '/nix/store/zarb4vcjgcp41cz2fakf8galqx50sxbm-nvidia-x11-418.74-5.2.9.drv' failed with exit code 2; last 10 log lines:
  /nix/store/gs2iagylqxayyva54jyiy58x5mplmcls-linux-5.2.9-dev/lib/modules/5.2.9/source/include/linux/mm.h:1080:6: note: previous declaration of 'put_user_pages' was here
   void put_user_pages(struct page **pages, unsigned long npages);
        ^~~~~~~~~~~~~~
  make[3]: *** [/nix/store/gs2iagylqxayyva54jyiy58x5mplmcls-linux-5.2.9-dev/lib/modules/5.2.9/source/scripts/Makefile.build:279: /build/kernel/nvidia-uvm/uvm8_tools.o] Error 1
  make[3]: *** Waiting for unfinished jobs....
  make[2]: *** [/nix/store/gs2iagylqxayyva54jyiy58x5mplmcls-linux-5.2.9-dev/lib/modules/5.2.9/source/Makefile:1597: _module_/build/kernel] Error 2
  make[2]: Leaving directory '/nix/store/gs2iagylqxayyva54jyiy58x5mplmcls-linux-5.2.9-dev/lib/modules/5.2.9/build'
  make[1]: *** [Makefile:179: sub-make] Error 2
  make[1]: Leaving directory '/nix/store/gs2iagylqxayyva54jyiy58x5mplmcls-linux-5.2.9-dev/lib/modules/5.2.9/source'
  make: *** [Makefile:81: modules] Error 2
[0 built (1 failed)]
error: build of '/nix/store/zarb4vcjgcp41cz2fakf8galqx50sxbm-nvidia-x11-418.74-5.2.9.drv' failed
```

**To Reproduce**
Set `boot.kernelPackages = pkgs.linuxPackages_latest;` and rebuild on a system using the non-legacy NVIDIA driver.

**Expected behavior**
Packages in stable should work with each other.

**Additional context**
Upgrading to the same version as in https://github.com/NixOS/nixpkgs/pull/66597 fixes the build problems.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.9, NixOS, 19.03.git.3924b34 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- linuxPackages_latest.nvidia_x11
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67482
