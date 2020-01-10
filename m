From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox: Segmentation fault (core dumped)
Date: Fri, 10 Jan 2020 19:17:43 +0000
Message-ID: <77460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77460
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Segmentation fault (core dumped)

```
Thread 1 ".VirtualBox-wra" received signal SIGSEGV, Segmentation fault.
0x00007ffff56f591c in XInternAtom () from /nix/store/w8an2bl1ahwr3m4csmpsxppf34gi4wv2-libX11-1.6.8/lib/libX11.so.6
(gdb) bt full
#0  0x00007ffff56f591c in XInternAtom () from /nix/store/w8an2bl1ahwr3m4csmpsxppf34gi4wv2-libX11-1.6.8/lib/libX11.so.6
No symbol table info available.
#1  0x00007ffff5f6a0ad in X11IsCompositingManagerRunning() () from /nix/store/r4i857clw44a1i034m0gfxw1mr8lk5j8-virtualbox-6.0.14/libexec/virtualbox/VBoxGlobal.so
No symbol table info available.
#2  0x00007ffff5ddb050 in VBoxGlobal::prepare() () from /nix/store/r4i857clw44a1i034m0gfxw1mr8lk5j8-virtualbox-6.0.14/libexec/virtualbox/VBoxGlobal.so
No symbol table info available.
#3  0x000000000046ddf8 in TrustedMain ()
No symbol table info available.
#4  0x000000000046b88e in main ()
No symbol table info available.
```

**To Reproduce**
Steps to reproduce the behavior:
1. try to run VirtualBox

**Expected behavior**

**Screenshots**
![image](https://user-images.githubusercontent.com/24027/72179585-39329400-33b3-11ea-8ebe-ea5a57944562.png)

**Additional context**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 20.03pre208413.e1eedf29e5d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre208413.e1eedf29e5d, nixos-hardware"`
 - channels(bbigras2): `"home-manager, nixos-19.09-19.09.1776.b926503738c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77460
