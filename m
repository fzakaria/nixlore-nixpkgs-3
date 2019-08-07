From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java version shipped with android studio not runnable
Date: Wed, 07 Aug 2019 20:14:16 +0000
Message-ID: <66293.c519251814@nixpkgs.nixlore.dev>
In-Reply-To: <66293@nixpkgs.nixlore.dev>
References: <66293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66293#issuecomment-519251814
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be on the complete wrong path here, but when I did compare the `java` binary in android-studio with the one installed in my user environment I found that the one major difference is that the user environment `java` has a dependency on

```
libz.so.1 => /nix/store/iiymx8j7nlar3gc23lfkcscvr61fng8s-zlib-1.2.11/lib/libz.so.1 (0x00007f51c05ce000)
```

And I have had similar issues I never quite got to the bottom of, involving libz with another binary. Strange enough that the `java` version which loads `libz` dynamically seems to work just fine..

_________
```
$ ldd $(which java)
	linux-vdso.so.1 (0x00007ffdcaf4e000)
	libpthread.so.0 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so.0 (0x00007f1792c6f000)
	libz.so.1 => /nix/store/iiymx8j7nlar3gc23lfkcscvr61fng8s-zlib-1.2.11/lib/libz.so.1 (0x00007f1792c50000)
	libjli.so => /nix/store/4ybi3p3b1llb54kh043s0p6pnp8qisyf-openjdk-8u202bga-jre/lib/openjdk/jre/lib/amd64/jli/libjli.so (0x00007f1792c3d000)
	libdl.so.2 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libdl.so.2 (0x00007f1792c38000)
	libc.so.6 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6 (0x00007f1792a82000)
	/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/ld-linux-x86-64.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f1792c92000)

$ ldd /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java
	linux-vdso.so.1 (0x00007ffef4efb000)
	libpthread.so.0 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libpthread.so.0 (0x00007f5a7df62000)
	libjli.so => /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/../lib/amd64/jli/libjli.so (0x00007f5a7df4c000)
	libdl.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libdl.so.2 (0x00007f5a7df47000)
	libc.so.6 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libc.so.6 (0x00007f5a7dd91000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f5a7df85000)
```
