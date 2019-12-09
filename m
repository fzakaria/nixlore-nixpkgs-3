From: "hdhog" <hdhog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio-stable emulator not working
Date: Mon, 09 Dec 2019 17:45:54 +0000
Message-ID: <75381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75381
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
android-studio-stable emulator not working show error 
```
5:36 PM	Emulator: /home/hdhog/Android/sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64: error while loading shared libraries: libuuid.so.1: cannot open shared object file: No such file or directory
```

ldd for qemu-system-x86_64 from android SDK
```
hdhog@wkhost ~/A/s/e/q/linux-x86_64> ldd qemu-system-x86_64
	linux-vdso.so.1 (0x00007ffc414c3000)
	librt.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/librt.so.1 (0x00007f1dd9653000)
	libpthread.so.0 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libpthread.so.0 (0x00007f1dd9632000)
	libutil.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libutil.so.1 (0x00007f1dd962d000)
	libQt5WebEngineWidgetsAndroidEmu.so.5 => not found
	libQt5WebChannelAndroidEmu.so.5 => not found
	libQt5NetworkAndroidEmu.so.5 => not found
	libQt5QmlAndroidEmu.so.5 => not found
	libQt5WebSocketsAndroidEmu.so.5 => not found
	libQt5CoreAndroidEmu.so.5 => not found
	libQt5GuiAndroidEmu.so.5 => not found
	libQt5WidgetsAndroidEmu.so.5 => not found
	libQt5SvgAndroidEmu.so.5 => not found
	libX11.so.6 => not found
	libdl.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libdl.so.2 (0x00007f1dd9624000)
	libm.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libm.so.6 (0x00007f1dd948e000)
	libc++.so.1 => not found
	libtcmalloc_minimal.so.4 => not found
	libemugl_common.so => not found
	libpulse.so.0 => not found
	libgcc_s.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libgcc_s.so.1 (0x00007f1dd9276000)
	libc.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libc.so.6 (0x00007f1dd90c0000)
	/nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/ld-linux-x86-64.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f1dd965f000)

```
**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixos.android-studio-stable
2. run android-studio and create empty project
3. build and run project

**Screenshots**
![image](https://user-images.githubusercontent.com/386666/70459067-d48ecb80-1acc-11ea-8029-7e32a765e396.png)

nix-info
```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3, channels(root): "nixos-19.09.1548.3a1861fcabc, home-manager-19.09", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75381
