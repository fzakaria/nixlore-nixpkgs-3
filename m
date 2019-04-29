From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 0.0.3 -> 0.0.4
Date: Mon, 29 Apr 2019 05:55:53 +0000
Message-ID: <60404.c487458554@nixpkgs.nixlore.dev>
In-Reply-To: <60404@nixpkgs.nixlore.dev>
References: <60404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60404#issuecomment-487458554
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it works fine on darwin, and —I'm guessing— in other Linux distributions
```
$ nix-build -A bazelisk
/nix/store/sxx04nqwz2sqg6yaqnyv33zp52m1qvwk-bazelisk-0.0.4
$ result/bin/bazelisk version
2019/04/28 22:25:18 Downloading https://releases.bazel.build/0.24.1/release/bazel-0.24.1-darwin-x86_64...
WARNING: --batch mode is deprecated. Please instead explicitly shut down your Bazel server using the command "bazel shutdown".
Build label: 0.24.1
Build target: bazel-out/darwin-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Tue Apr 2 16:32:47 2019 (1554222767)
Build timestamp: 1554222767
Build timestamp as int: 1554222767
```
but fails on NixOS, and is not trivial to fix:
```
$ ldd /home/marsam/.cache/bazelisk/bin/bazel-0.24.1-linux-x86_64
	linux-vdso.so.1 (0x00007ffca7593000)
	librt.so.1 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/librt.so.1 (0x00007fbc99d29000)
	libdl.so.2 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libdl.so.2 (0x00007fbc99d24000)
	libpthread.so.0 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so.0 (0x00007fbc99d03000)
	libm.so.6 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libm.so.6 (0x00007fbc99b6d000)
	libstdc++.so.6 => not found
	libgcc_s.so.1 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libgcc_s.so.1 (0x00007fbc99957000)
	libc.so.6 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6 (0x00007fbc9979f000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fbc99d35000)
```
I think we could add a warning in `meta.longDescription`, what do you think?
