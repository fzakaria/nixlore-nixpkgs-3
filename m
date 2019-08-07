From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java version shipped with android studio not runnable
Date: Wed, 07 Aug 2019 19:47:05 +0000
Message-ID: <66293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66293
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running a gradle builds in android-studio I get:

```
Process 'command '/nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java'' finished with non-zero exit value 1
```

Running this very same executable in a shell gives me:
```
$ /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java
bash: /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java: No such file or directory
```

which I only ever encountered when the executable is compiled for the wrong architecture or not some shared libraries are missing. But:

```
$ file /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java
/nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.24, not stripped

$ ldd /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/java
	linux-vdso.so.1 (0x00007ffe2191e000)
	libpthread.so.0 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libpthread.so.0 (0x00007fba9ffdf000)
	libjli.so => /nix/store/nzk9d8lrf834rpnf6kyfnx9p2llhxf1g-android-studio-stable-3.4.2.0/jre/bin/../lib/amd64/jli/libjli.so (0x00007fba9ffc9000)
	libdl.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libdl.so.2 (0x00007fba9ffc4000)
	libc.so.6 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libc.so.6 (0x00007fba9fe0e000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fbaa0002000)
```

So I am a bit lost here...

**To Reproduce**

Steps to reproduce the behavior:
1. `git clone git@github.com:Enteee/Universe.git`
2. `cd Universe`
3. `git reset --hard 827a81d0b862ca596cb783478361c59b879e0f77`
4. `nix-shell`
5. `android-studio`
6. build

**Expected behavior**
Java binary should run

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.136, NixOS, 19.09pre188002.e275a6c2f38 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre188002.e275a6c2f38, nixos-hardware, nixpkgs-19.09pre187222.002b853782e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66293
