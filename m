From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris fails to find Vulkan or OpenGL libraries
Date: Wed, 18 Sep 2019 17:20:11 +0000
Message-ID: <69037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69037
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Lutris fails to find Vulkan and OpenGL libraries and generally does not work (for me)

**To Reproduce**
Steps to reproduce the behavior:
1. `nix run nixpkgs.lutris -c lutris`
Observe:
```
/usr/bin/ldconfig: Can't open cache file /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/etc/ld.so.cache
: No such file or directory
2019-09-18 19:14:57,708: Failed to get libraries from ldconfig: Command '['/usr/bin/ldconfig', '-p']' returned non-zero exit status 1.
2019-09-18 19:14:58,497: Running Lutris 0.5.3
2019-09-18 19:14:58,498: Using Intel Open Source Technology Center
2019-09-18 19:14:58,498: Running Mesa driver 18.3.4 on Mesa DRI Intel(R) HD Graphics 520 (Skylake GT2)  (0x1916)
2019-09-18 19:14:58,498: GPU: 8086:1916 17AA:504A using i915 drivers
2019-09-18 19:14:58,498: i386 libGL.so.1 missing (needed by opengl)
2019-09-18 19:14:58,499: x86_64 libGL.so.1 missing (needed by opengl)
2019-09-18 19:14:58,499: i386 libvulkan.so.1 missing (needed by vulkan)
2019-09-18 19:14:58,499: x86_64 libvulkan.so.1 missing (needed by vulkan)
2019-09-18 19:15:00,675: Vulkan is supported
2019-09-18 19:15:01,649: Updating DXVK version
```

**Expected behavior**
Smooth execution

**Screenshots**
![2019-09-18-19:17:17-screenshot](https://user-images.githubusercontent.com/12877905/65170455-fa19b500-da48-11e9-9730-21fcc91416f8.png)


**Additional context**
I'm on `19.03`. Lutris and latest vulkan packages are added via overlay from `nixos-unstable` channel

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.143, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/home/rvolosatovs/src/github.com/rvolosatovs/infrastructure/vendor/nixpkgs/nixos`

cc @Chiiruno

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69037
