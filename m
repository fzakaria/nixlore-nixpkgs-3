From: "squarfed" <squarfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building a react-native Android project fails (gradle)
Date: Tue, 29 Oct 2019 08:21:23 +0000
Message-ID: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220
X-GitHub-Login: squarfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone using Nixos to build react-native projects?

The command `./gradlew build --stacktrace` fails with error

```
com.android.builder.internal.aapt.v2.Aapt2InternalException: AAPT2 aapt2-3.4.1-5326820-linux 
Daemon #0: Daemon startup failed
```
And a some lines below:
```
Caused by: java.io.IOException: Cannot run program "/home/federico/.gradle/caches/transforms-2/files-2.1/2df53a66e454f1abff0680fcd8c73763/aapt2-3.4.1-5326820-linux/aapt2": error=2, No such file or directory
```
However said file is there:
```
$ ls -lh ~/.gradle/caches/transforms-2/files-2.1/2df53a66e454f1abff0680fcd8c73763/aapt2-3.4.1-5326820-linux/
total 4.1M
-rwx-w---- 1 federico users 4.0M Oct 29 09:20 aapt2
drwx-w---- 2 federico users 4.0K Oct 29 09:20 META-INF
-rw--w---- 1 federico users  11K Oct 29 09:20 NOTICE
```
and
```
 $ ldd /home/federico/.gradle/caches/transforms-2/files-2.1/2df53a66e454f1abff0680fcd8c73763/aapt2-3
.4.1-5326820-linux/aapt2
	linux-vdso.so.1 (0x00007fffaf7b7000)
	libdl.so.2 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libdl.so.2 (0x00007f436aa01000)
	libpthread.so.0 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libpthread.so.0 (0x00007f436a9e0000)
	libm.so.6 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6 (0x00007f436a84a000)
	librt.so.1 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/librt.so.1 (0x00007f436a840000)
	libgcc_s.so.1 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libgcc_s.so.1 (0x00007f436a62a000)
	libc.so.6 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6 (0x00007f436a474000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f436ad53000)
```
### Edit: ###
Running through ld-linux works
```
/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/ld-linux-x86-64.so.2 ./aapt2
error: no subcommand specified.
```
Am I missing something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72220
