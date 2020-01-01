From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Wed, 01 Jan 2020 17:09:29 +0000
Message-ID: <76420.c570068220@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-570068220
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building my app, after fixing some issues related to changed library versions, the build now fails with this:

```
AAPT err(Facade for 1549942191): $ANDROID_HOME/build-tools/27.0.3/aapt2: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
AAPT err(Facade for 657220039): $ANDROID_HOME/build-tools/27.0.3/aapt2: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
AAPT err(Facade for 1437643150): $ANDROID_HOME/build-tools/27.0.3/aapt2: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
Slave 1437643150 failed to start                                        
java.lang.RuntimeException: AAPT slave failed to start. Please make sure the current build tools (located at $ANDROID_HOME/build-tools/27.0.3/aapt2) are not corrupted.
```

And when checking the `aapt` binary with `ldd`:
```
$ ldd $ANDROID_HOME/build-tools/27.0.3/aapt2
	linux-vdso.so.1 (0x00007fff105cf000)
	libc++.so => $ANDROID_HOME/build-tools/27.0.3/lib64/libc++.so (0x00007fa8bb336000)
	libz.so.1 => not found
	libpthread.so.0 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libpthread.so.0 (0x00007fa8bb315000)
	libm.so.6 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libm.so.6 (0x00007fa8bb17f000)
	libgcc_s.so.1 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libgcc_s.so.1 (0x00007fa8baf69000)
	libc.so.6 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libc.so.6 (0x00007fa8badb3000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fa8bb66d000)
	librt.so.1 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/librt.so.1 (0x00007fa8bada7000)
	libdl.so.2 => /nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libdl.so.2 (0x00007fa8bada2000)
```

We can see it looks like it is missing `libz.so.1`. I'll try to find the package for it later.

I guess this midght be fixed by patching `aapt` binary, but I'm not sure how to do that since it is not installed through nix.

At this point, I'm not sure if this is an issue with my setup or the flutter package. I installed the android sdk through android studio's package manager. I'm using Android Studio v3.5.3.

For the curious, the flutter project I'm trying to compile can be found here: https://kolaente.dev/vikunja/app/src/branch/fix/updated-fixes
The branch I'm using to fix it is `fix/updated-fixes`.

Edit: The app is building in my CI, which is running in a docker container based on ubuntu, so the app itself is definitly working.
